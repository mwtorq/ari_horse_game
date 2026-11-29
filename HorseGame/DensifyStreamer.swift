import Combine
import Foundation
import SceneKit
import SwiftUI

/// Launch flag `-DensifyOff` skips Soft + washer densify (ranch and NYC) for isolation.
/// Runtime failures also flip densify off so launch/scene entry never traps.
enum DensifyGate {
    private static let lock = NSLock()
    private static var runtimeDisabled = false

    static var isOff: Bool {
        if launchFlagOff { return true }
        lock.lock(); defer { lock.unlock() }
        return runtimeDisabled
    }

    private static var launchFlagOff: Bool {
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-DensifyOff") { return true }
        return args.contains(where: { $0.hasPrefix("-DensifyOff=") && $0 != "-DensifyOff=0" && !$0.hasSuffix("=false") })
    }

    /// Call from densify error paths — logs and disables densify for the rest of the process.
    static func disableForError(_ message: String) {
        lock.lock()
        runtimeDisabled = true
        lock.unlock()
        NSLog("[densify] disabled: %@", message)
        DispatchQueue.main.async {
            DensifyLoadingState.shared.forceIdle()
        }
    }
}

/// Shared progress for ranch / opening densify overlays.
final class DensifyLoadingState: ObservableObject {
    static let shared = DensifyLoadingState()

    @Published private(set) var isActive = false
    @Published private(set) var progress: Double = 0
    @Published private(set) var label = "Loading detail…"

    private var pending = 0
    private let lock = NSLock()

    func begin(label: String) {
        lock.lock()
        pending += 1
        let active = pending
        lock.unlock()
        DispatchQueue.main.async {
            self.label = label
            if active == 1 {
                self.isActive = true
                self.progress = 0.02
            }
        }
    }

    func setProgress(_ value: Double, label: String? = nil) {
        DispatchQueue.main.async {
            if let label { self.label = label }
            self.progress = min(1, max(0, value))
        }
    }

    func end() {
        lock.lock()
        pending = max(0, pending - 1)
        let done = pending == 0
        lock.unlock()
        DispatchQueue.main.async {
            if done {
                self.progress = 1
                self.isActive = false
                SimReadyMarker.markDensifyDone("any")
            }
        }
    }

    func forceIdle() {
        lock.lock()
        pending = 0
        lock.unlock()
        isActive = false
        progress = 0
        SimReadyMarker.markDensifyDone("any")
    }
}

/// Background parse + chunked SceneKit attach for Soft tips and ranch washers.
/// First-look chunks near `focus` land within a few seconds; the rest streams in.
final class DensifyStreamer {
    static let shared = DensifyStreamer()

    private let bg = DispatchQueue(label: "com.timberwilde.densify.stream", qos: .userInitiated)
    private let chunkSize: Float = 16
    private let firstLookRadius: Float = 36
    private let liveRadius: Float = 72

    private var washerChunks: [ChunkKey: ChunkNode] = [:]
    private var softChunks: [ChunkKey: ChunkNode] = [:]
    private var focus = SCNVector3Zero
    private var lodTick = 0
    /// Densify jobs wait until a scene arms the streamer (never at cold app launch).
    private var armed = false
    private var pendingStarts: [() -> Void] = []
    private let armLock = NSLock()

    /// Ranch stream completion bookkeeping — CI waits for 100% tips+washers, not first-look.
    private var ranchTipsCount = 0
    private var ranchWashersCount = 0
    private var ranchStreamStarted: CFAbsoluteTime?
    private var ranchSoftFinished = false
    private var ranchWashersFinished = false
    private let ranchCompleteLock = NSLock()

    private struct ChunkKey: Hashable {
        var x: Int
        var z: Int
    }

    private final class ChunkNode {
        let key: ChunkKey
        var center: SCNVector3
        var node: SCNNode?
        var pendingBuild: (() -> SCNNode)?
        var attached = false

        init(key: ChunkKey, center: SCNVector3) {
            self.key = key
            self.center = center
        }
    }

    private init() {}

    /// Call from ranch / opening / worldmap scene appear — not from `@main` / title.
    func armForScene() {
        armLock.lock()
        armed = true
        let jobs = pendingStarts
        pendingStarts.removeAll()
        armLock.unlock()
        for job in jobs { job() }
    }

    private func enqueueStart(_ job: @escaping () -> Void) {
        guard !DensifyGate.isOff else { return }
        armLock.lock()
        if armed {
            armLock.unlock()
            job()
        } else {
            pendingStarts.append(job)
            armLock.unlock()
        }
    }

    // MARK: - Public entry

    func startRanchWashers(into host: SCNNode, focus: SCNVector3) {
        enqueueStart { [weak self] in self?.runRanchWashers(into: host, focus: focus) }
    }

    private func runRanchWashers(into host: SCNNode, focus: SCNVector3) {
        guard !DensifyGate.isOff else { return }
        self.focus = focus
        DensifyLoadingState.shared.begin(label: "Loading ranch washers…")
        bg.async { [weak self] in
            guard let self else { return }
            let loaded = autoreleasepool { DensifyRanchRuntime.loadPlacedRanchRecords() }
            let placed = DensifyRanchRuntime.budgetPlacedRecords(loaded)
            SimReadyMarker.densifyLog(
                String(format: "ranch washers budgeted %d / %d (blobs, not tori)", placed.count, loaded.count)
            )
            self.ranchCompleteLock.lock()
            self.ranchWashersCount = placed.count
            self.ranchWashersFinished = false
            self.ranchWasherAttachFrac = 0
            if self.ranchStreamStarted == nil {
                self.ranchStreamStarted = CFAbsoluteTimeGetCurrent()
            }
            self.ranchCompleteLock.unlock()
            var buckets: [ChunkKey: [(DensifyRanchRuntime.WasherRecord, SCNVector3)]] = [:]
            for item in placed {
                let key = self.chunkKey(for: item.world)
                buckets[key, default: []].append((item.0, item.world))
            }
            var chunks: [ChunkNode] = []
            // Larger chunks — shared pebble clones are cheap vs former SCNTorus × 670k.
            let maxPerChunk = 500
            for (key, items) in buckets {
                let cx = (Float(key.x) + 0.5) * self.chunkSize
                let cz = (Float(key.z) + 0.5) * self.chunkSize
                let center = SCNVector3(cx, 0, cz)
                var offset = 0
                var part = 0
                while offset < items.count {
                    let end = min(items.count, offset + maxPerChunk)
                    let slice = Array(items[offset..<end])
                    offset = end
                    let partKey = ChunkKey(x: key.x, z: key.z &* 1000 &+ part)
                    part += 1
                    let chunk = ChunkNode(key: partKey, center: center)
                    let snapshot = slice
                    let nameX = key.x
                    let nameZ = key.z
                    let namePart = part
                    chunk.pendingBuild = {
                        let tmp = SCNNode()
                        for (rec, world) in snapshot {
                            let node = DensifyRanchRuntime.makeWasherNode(rec)
                            node.position = world
                            // Y sits on ground — authored offset.y can float rings.
                            node.position.y = min(0.04, max(0.004, world.y))
                            node.castsShadow = false
                            tmp.addChildNode(node)
                        }
                        tmp.name = "htWasherChunk.\(nameX).\(nameZ).\(namePart)"
                        tmp.castsShadow = false
                        return tmp
                    }
                    chunks.append(chunk)
                }
            }
            chunks.sort { self.dist2($0.center, focus) < self.dist2($1.center, focus) }
            DispatchQueue.main.async {
                for c in chunks { self.washerChunks[c.key] = c }
                self.attachFirstLook(chunks, host: host, kind: .washers)
            }
        }
    }

    func startRanchSoft(into host: SCNNode, focus: SCNVector3) {
        enqueueStart { [weak self] in self?.runRanchSoft(into: host, focus: focus) }
    }

    private func runRanchSoft(into host: SCNNode, focus: SCNVector3) {
        guard !DensifyGate.isOff else { return }
        self.focus = focus
        DensifyLoadingState.shared.begin(label: "Loading soft tips…")
        bg.async { [weak self] in
            guard let self else { return }
            let tips = autoreleasepool { DensifySoftRuntime.loadRanchTips() }
            self.ranchCompleteLock.lock()
            self.ranchTipsCount = tips.count
            self.ranchSoftFinished = false
            self.ranchSoftAttachFrac = 0
            if self.ranchStreamStarted == nil {
                self.ranchStreamStarted = CFAbsoluteTimeGetCurrent()
            }
            self.ranchCompleteLock.unlock()
            struct SoftItem {
                var tip: DensifySoftRuntime.Tip
                var origin: SCNVector3
                var near: Bool
            }
            var items: [SoftItem] = []
            items.reserveCapacity(tips.count)
            for tip in tips {
                guard let place = WorldPlace(rawValue: tip.place) else { continue }
                let origin = WorldCoords3D.place(place)
                let near = self.dist2(origin, focus) <= self.firstLookRadius * self.firstLookRadius
                items.append(SoftItem(tip: tip, origin: origin, near: near))
            }
            // Prefer hubs the pasture camera sees first.
            let hubRank: [String: Int] = [
                "pasture": 0, "lawn": 1, "barn": 2, "house": 3, "washRack": 4,
            ]
            items.sort { a, b in
                let ra = hubRank[a.tip.place] ?? 50
                let rb = hubRank[b.tip.place] ?? 50
                if ra != rb { return ra < rb }
                return self.dist2(a.origin, focus) < self.dist2(b.origin, focus)
            }

            // Many tips share one place origin — batch by tip count so flatten stays cheap.
            let batchSize = 20
            var chunks: [ChunkNode] = []
            var batchIdx = 0
            var i = 0
            while i < items.count {
                let end = min(items.count, i + batchSize)
                let group = Array(items[i..<end])
                i = end
                let center = group[0].origin
                let key = ChunkKey(x: batchIdx, z: hubRank[group[0].tip.place] ?? 50)
                batchIdx += 1
                let near = group.contains(where: { $0.near })
                let chunk = ChunkNode(key: key, center: center)
                let snapshot = group
                let batchId = batchIdx
                chunk.pendingBuild = {
                    let tmp = SCNNode()
                    for item in snapshot {
                        let maxCount = item.near ? 5 : 2
                        // Always omit glitter/ring-prone layouts — first-look soft discs
                        // read as giant multicolored washers (46321458338).
                        let omit: Set<String> = [
                            "bees", "dew", "butterfly", "shadow", "cloth", "base",
                        ]
                        let groups = DensifySoftRuntime.buildGroups(
                            for: item.tip,
                            origin: SCNVector3(item.origin.x, 0, item.origin.z),
                            skip: { _ in false },
                            maxCount: maxCount,
                            omitLayoutKeys: omit,
                            sphereSegments: item.near ? 8 : 6
                        )
                        for g in groups {
                            tmp.addChildNode(g)
                        }
                    }
                    // Preserve Materials3D.matte colors. flattenedClone was washing densify to white spikes.
                    tmp.enumerateChildNodes { node, _ in
                        node.castsShadow = false
                        guard let mat = node.geometry?.firstMaterial else { return }
                        mat.lightingModel = .lambert
                        mat.metalness.contents = NSNumber(value: 0.0)
                        if mat.roughness.contents == nil {
                            mat.roughness.contents = NSNumber(value: 0.78)
                        }
                    }
                    tmp.name = "htSoftChunk.\(batchId)"
                    tmp.castsShadow = false
                    return tmp
                }
                // Keep first-look batches near focus so attachFirstLook picks them.
                if near || (hubRank[group[0].tip.place] ?? 99) <= 3 {
                    chunk.center = SCNVector3(
                        focus.x + Float(batchIdx % 3),
                        0,
                        focus.z + Float(batchIdx / 3)
                    )
                }
                chunks.append(chunk)
            }
            // Preserve priority order (already sorted); firstLookRadius filter uses centers.
            DispatchQueue.main.async {
                for c in chunks { self.softChunks[c.key] = c }
                self.attachFirstLook(chunks, host: host, kind: .soft)
            }
        }
    }

    /// NYC apartment densify — parse off main, bake per-anchor on main in batches.
    func startOpeningDensify(
        anchors: [OpeningAnchor: SCNNode],
        completion: @escaping (OpeningDensify3D.Summary) -> Void
    ) {
        enqueueStart { [weak self] in
            self?.runOpeningDensify(anchors: anchors, completion: completion)
        }
    }

    private func runOpeningDensify(
        anchors: [OpeningAnchor: SCNNode],
        completion: @escaping (OpeningDensify3D.Summary) -> Void
    ) {
        if DensifyGate.isOff {
            DispatchQueue.main.async {
                SimReadyMarker.markDensifyDone("opening")
                completion(.init())
            }
            return
        }
        DensifyLoadingState.shared.begin(label: "Loading apartment detail…")
        bg.async {
            let stream = DensifySoftRuntime.nycStream
            let tips = autoreleasepool { DensifySoftRuntime.tips(stream: stream) }
            let records = autoreleasepool { DensifyRanchRuntime.records(stream: stream) }
            DispatchQueue.main.async {
                guard !DensifyGate.isOff else {
                    DensifyLoadingState.shared.end()
                    completion(.init())
                    return
                }
                let summary = OpeningDensify3D.applyPrepared(
                    tips: tips,
                    records: records,
                    anchors: anchors
                )
                DensifyLoadingState.shared.setProgress(1, label: "Apartment detail ready")
                DensifyLoadingState.shared.end()
                completion(summary)
            }
        }
    }

    /// Call from the immersive tick with the camera/horse focus so far chunks can live/hide.
    func updateFocus(_ position: SCNVector3) {
        focus = position
        lodTick += 1
        guard lodTick % 15 == 0 else { return }
        let r2 = liveRadius * liveRadius
        for store in [washerChunks, softChunks] {
            for (_, chunk) in store {
                guard let node = chunk.node else { continue }
                let d2 = dist2(chunk.center, position)
                node.isHidden = d2 > r2
            }
        }
    }

    // MARK: - Attach pipeline

    private enum Kind { case washers, soft }

    private func attachFirstLook(_ chunks: [ChunkNode], host: SCNNode, kind: Kind) {
        let near = chunks.filter { dist2($0.center, focus) <= firstLookRadius * firstLookRadius }
        let far = chunks.filter { dist2($0.center, focus) > firstLookRadius * firstLookRadius }
        // Cap first-look work so the main thread returns in a few seconds.
        let firstCap = kind == .soft ? 8 : 12
        let prioritized = near.isEmpty ? chunks : (near + far)
        let firstBatch = Array(prioritized.prefix(firstCap))
        let rest = Array(prioritized.dropFirst(firstCap))

        let total = max(1, chunks.count)
        var done = 0
        let streamStarted = CFAbsoluteTimeGetCurrent()

        func finishOne() {
            done += 1
            let frac = Double(done) / Double(total)
            // Combined bar — Soft must NOT jump to a 45% baseline (looked like a stall
            // at Soft tips ~45% even while washers were already done).
            ranchCompleteLock.lock()
            if kind == .washers {
                ranchWasherAttachFrac = frac
            } else {
                ranchSoftAttachFrac = frac
            }
            let overall = 0.45 * ranchWasherAttachFrac + 0.55 * ranchSoftAttachFrac
            let softFrac = ranchSoftAttachFrac
            let washFrac = ranchWasherAttachFrac
            ranchCompleteLock.unlock()
            DensifyLoadingState.shared.setProgress(
                overall,
                label: kind == .washers
                    ? String(format: "Washers %.0f%%", washFrac * 100)
                    : String(format: "Soft tips %.0f%%", softFrac * 100)
            )
            // Progress-rate breadcrumb every ~10 chunks (CI Soft tips stall RCA).
            if done == 1 || done == total || done % 10 == 0 {
                let dt = max(0.001, CFAbsoluteTimeGetCurrent() - streamStarted)
                let rate = Double(done) / dt
                SimReadyMarker.densifyLog(String(
                    format: "%@ progress %d/%d (%.0f%% of phase) rate=%.2f chunks/s overall=%.0f%%",
                    kind == .washers ? "washers" : "soft",
                    done, total, frac * 100, rate, overall * 100
                ))
            }
        }

        // Washers are cheap clones now — higher perFrame. Soft tips stay modest.
        let firstPerFrame = kind == .washers ? 6 : 4
        let restPerFrame = kind == .washers ? 4 : 3
        // First-look then far stream. Overlay + densify-done only after FULL stream
        // (verification requires ranch soft 100% with tip/washer counts — not first-look).
        attachBatch(firstBatch, host: host, index: 0, perFrame: firstPerFrame, onEach: finishOne) {
            self.streamBatch(rest, host: host, perFrame: restPerFrame, onEach: finishOne) {
                let dt = max(0.001, CFAbsoluteTimeGetCurrent() - streamStarted)
                SimReadyMarker.densifyLog(String(
                    format: "%@ stream attach done in %.1fs (%.2f chunks/s)",
                    kind == .washers ? "washers" : "soft",
                    dt, Double(total) / dt
                ))
                DensifyLoadingState.shared.end()
                self.noteRanchKindFullyStreamed(kind)
            }
        }
    }

    private var ranchStream100Handlers: [() -> Void] = []
    /// Attach fractions for combined overlay (0…1 each). Soft must not own a 0.45 baseline alone.
    private var ranchWasherAttachFrac = 0.0
    private var ranchSoftAttachFrac = 0.0

    /// Runs after ranch soft+washer streams both finish (or immediately if already done / DensifyOff).
    func onRanchStream100(_ handler: @escaping () -> Void) {
        if DensifyGate.isOff {
            DispatchQueue.main.async { handler() }
            return
        }
        ranchCompleteLock.lock()
        let done = ranchSoftFinished && ranchWashersFinished
        if done {
            ranchCompleteLock.unlock()
            DispatchQueue.main.async { handler() }
            return
        }
        ranchStream100Handlers.append(handler)
        ranchCompleteLock.unlock()
    }

    private func noteRanchKindFullyStreamed(_ kind: Kind) {
        ranchCompleteLock.lock()
        switch kind {
        case .soft: ranchSoftFinished = true
        case .washers: ranchWashersFinished = true
        }
        let softDone = ranchSoftFinished
        let washDone = ranchWashersFinished
        let tips = ranchTipsCount
        let washers = ranchWashersCount
        let started = ranchStreamStarted
        let handlers: [() -> Void]
        if softDone && washDone {
            handlers = ranchStream100Handlers
            ranchStream100Handlers.removeAll()
        } else {
            handlers = []
        }
        ranchCompleteLock.unlock()

        let label = kind == .soft ? "soft tips" : "washers"
        SimReadyMarker.densifyLog(String(
            format: "ranch %@ stream finished (tips=%d washers=%d)", label, tips, washers
        ))
        guard softDone && washDone else { return }
        let dt = CFAbsoluteTimeGetCurrent() - (started ?? CFAbsoluteTimeGetCurrent())
        SimReadyMarker.markRanchStream100(tips: tips, washers: washers, seconds: dt)
        // Belt-and-suspenders: dismiss overlay even if per-stream end() pending races.
        DispatchQueue.main.async {
            DensifyLoadingState.shared.forceIdle()
        }
        for h in handlers {
            DispatchQueue.main.async { h() }
        }
    }

    private func attachBatch(
        _ chunks: [ChunkNode],
        host: SCNNode,
        index: Int,
        perFrame: Int,
        onEach: @escaping () -> Void,
        done: @escaping () -> Void
    ) {
        guard index < chunks.count else {
            done()
            return
        }
        let end = min(chunks.count, index + perFrame)
        for i in index..<end {
            let chunk = chunks[i]
            if let build = chunk.pendingBuild {
                chunk.pendingBuild = nil
                if DensifyGate.isOff {
                    onEach()
                    continue
                }
                let node: SCNNode? = autoreleasepool { build() }
                guard let node else {
                    DensifyGate.disableForError("chunk bake returned nil")
                    onEach()
                    continue
                }
                chunk.node = node
                chunk.attached = true
                let d2 = dist2(chunk.center, focus)
                node.isHidden = d2 > liveRadius * liveRadius
                host.addChildNode(node)
            }
            onEach()
        }
        DispatchQueue.main.async {
            self.attachBatch(chunks, host: host, index: end, perFrame: perFrame, onEach: onEach, done: done)
        }
    }

    private func streamBatch(
        _ chunks: [ChunkNode],
        host: SCNNode,
        perFrame: Int,
        onEach: @escaping () -> Void,
        done: @escaping () -> Void
    ) {
        attachBatch(chunks, host: host, index: 0, perFrame: perFrame, onEach: onEach, done: done)
    }

    private func chunkKey(for p: SCNVector3) -> ChunkKey {
        ChunkKey(x: Int(floor(p.x / chunkSize)), z: Int(floor(p.z / chunkSize)))
    }

    private func dist2(_ a: SCNVector3, _ b: SCNVector3) -> Float {
        let dx = a.x - b.x
        let dz = a.z - b.z
        return dx * dx + dz * dz
    }
}
