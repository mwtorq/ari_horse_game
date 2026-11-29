import Foundation
import SceneKit
import UIKit

/// Loads Soft densify tips from compact `DensifyData/soft_tips.<stream>.bin` (HTDS)
/// shards, with legacy JSON fallback (`soft_tips.<stream>.json` / `.pNN.json`).
enum DensifySoftRuntime {
    /// Densify stream ids — packaging prefers soft_tips.<stream>.bin (HTDS v1).
    static let streamIds = ["ht", "worldmap", "opening", "htart", "nyc"]

    struct Tip: Decodable {
        struct Part: Decodable {
            var name: String
            var rgba: [Double]
            var roughness: Double
            var radius: Double
            var scale: [Double]
        }

        struct Layout: Decodable {
            var count: Int?
            var y: Float?
            var ox0: Float?
            var oxStep: Float?
            var oz0: Float?
            var ozStep: Float?
            var cols: Int?

            var resolvedCount: Int { max(0, count ?? 0) }
            var resolvedCols: Int { let c = cols ?? 1; return c > 0 ? c : 1 }
            var resolvedY: Float { y ?? 0 }
            var resolvedOx0: Float { ox0 ?? 0 }
            var resolvedOxStep: Float { oxStep ?? 0 }
            var resolvedOz0: Float { oz0 ?? 0 }
            var resolvedOzStep: Float { ozStep ?? 0 }
        }

        var id: String
        var place: String
        var prefix: String
        var parts: [String: Part]
        var layout: [String: Layout]
    }

    /// NYC apartment stream — rendered only by `OpeningScene3D` on apartment anchors, never on the ranch.
    static let nycStream = "nyc"
    /// World-map stream — rendered only by `DensifyWorldMapRuntime`, never on the ranch.
    static let worldmapStream = "worldmap"
    /// Opening stream — apartment Soft tips; never scatter on the immersive ranch.
    static let openingStream = "opening"

    static let ranchExcludedStreams: Set<String> = [nycStream, worldmapStream, openingStream]

    private static var cachedTipsByShard: [String: [Tip]] = [:]
    private static let cacheLock = NSLock()

    /// Ranch: every stream shard except `nyc` / `worldmap` / `opening`.
    /// Parses and attaches asynchronously via `DensifyStreamer` (never blocks the main thread).
    static func applyAll(on root: SCNNode) {
        guard !DensifyGate.isOff else { return }
        let host = SCNNode()
        host.name = "htDensifySoft"
        root.addChildNode(host)
        DensifyStreamer.shared.startRanchSoft(into: host, focus: WorldCoords3D.place(.pasture))
    }

    /// Background-safe ranch tip catalog (excludes `nyc` / `worldmap` / `opening`).
    static func loadRanchTips() -> [Tip] {
        loadTips(where: { !ranchExcludedStreams.contains($0) })
    }

    /// Tips from one stream's shards only (`soft_tips.<stream>.json` + `soft_tips.<stream>.pNN.json`).
    static func tips(stream: String) -> [Tip] {
        loadTips(where: { $0 == stream })
    }

    /// `soft_tips.ht.p00.json` → `ht`; legacy `soft_tips.json` → "".
    static func streamId(ofShard url: URL) -> String {
        let parts = url.deletingPathExtension().lastPathComponent.split(separator: ".")
        return parts.count >= 2 ? String(parts[1]) : ""
    }

    private static func loadTips(where includeStream: (String) -> Bool) -> [Tip] {
        var tips: [Tip] = []
        var seen = Set<String>()
        for url in softTipShardURLs() where includeStream(streamId(ofShard: url)) {
            let key = url.lastPathComponent
            guard seen.insert(key).inserted else { continue }
            cacheLock.lock()
            if let cached = cachedTipsByShard[key] {
                cacheLock.unlock()
                tips.append(contentsOf: cached)
                continue
            }
            cacheLock.unlock()
            do {
                let raw = try Data(contentsOf: url)
                let decoded: [Tip]
                if url.pathExtension.lowercased() == "bin" || raw.starts(with: Data("HTDS".utf8)) {
                    decoded = try decodeHTDS(raw, url: url)
                } else {
                    let json = try decodeSoftPayload(raw, url: url)
                    decoded = try JSONDecoder().decode([Tip].self, from: json)
                }
                cacheLock.lock()
                cachedTipsByShard[key] = decoded
                cacheLock.unlock()
                tips.append(contentsOf: decoded)
            } catch {
                cacheLock.lock()
                cachedTipsByShard[key] = []
                cacheLock.unlock()
                DensifyGate.disableForError("soft tips shard \(key) failed: \(error)")
            }
        }
        return tips
    }

    private static func softTipShardURLs() -> [URL] {
        var urls: [URL] = []
        let bundle = Bundle.main
        // Prefer compact HTDS binaries.
        if let bins = bundle.urls(forResourcesWithExtension: "bin", subdirectory: "DensifyData") {
            urls.append(contentsOf: bins.filter { $0.lastPathComponent.hasPrefix("soft_tips.") })
        }
        if urls.filter({ $0.pathExtension == "bin" }).isEmpty,
           let bins = bundle.urls(forResourcesWithExtension: "bin", subdirectory: nil) {
            urls.append(contentsOf: bins.filter { $0.lastPathComponent.hasPrefix("soft_tips.") })
        }
        for stream in streamIds {
            let unpart = "soft_tips.\(stream)"
            if let u = bundle.url(forResource: unpart, withExtension: "bin", subdirectory: "DensifyData")
                ?? bundle.url(forResource: unpart, withExtension: "bin"),
               !urls.contains(u) {
                urls.append(u)
            }
        }
        // Legacy JSON fallback (workers / nyc).
        if let all = bundle.urls(forResourcesWithExtension: "json", subdirectory: "DensifyData") {
            urls.append(contentsOf: all.filter { $0.lastPathComponent.hasPrefix("soft_tips.") })
        }
        if let all = bundle.urls(forResourcesWithExtension: "json", subdirectory: nil) {
            for u in all where u.lastPathComponent.hasPrefix("soft_tips.") && !urls.contains(u) {
                urls.append(u)
            }
        }
        for stream in streamIds {
            let unpart = "soft_tips.\(stream)"
            if let u = bundle.url(forResource: unpart, withExtension: "json", subdirectory: "DensifyData")
                ?? bundle.url(forResource: unpart, withExtension: "json"),
               !urls.contains(u) {
                urls.append(u)
            }
            for part in 0..<100 {
                let base = "soft_tips.\(stream).p" + String(format: "%02d", part)
                if let u = bundle.url(forResource: base, withExtension: "json", subdirectory: "DensifyData")
                    ?? bundle.url(forResource: base, withExtension: "json") {
                    if !urls.contains(u) { urls.append(u) }
                } else if part > 0 {
                    break
                }
            }
        }
        if let legacy = bundle.url(forResource: "soft_tips", withExtension: "json", subdirectory: "DensifyData")
            ?? bundle.url(forResource: "soft_tips", withExtension: "json"),
           !urls.contains(legacy) {
            urls.append(legacy)
        }
        // Prefer .bin over .json for the same stream stem.
        var best: [String: URL] = [:]
        for u in urls {
            let stem = u.deletingPathExtension().lastPathComponent
            if let existing = best[stem] {
                if existing.pathExtension == "json" && u.pathExtension == "bin" {
                    best[stem] = u
                }
            } else {
                best[stem] = u
            }
        }
        // Also drop json siblings when soft_tips.<stream>.bin exists.
        let binStreams = Set(best.values.filter { $0.pathExtension == "bin" }.map { streamId(ofShard: $0) })
        let filtered = best.values.filter { url in
            if url.pathExtension == "json" && binStreams.contains(streamId(ofShard: url)) {
                return false
            }
            return true
        }
        return filtered.sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    private static func decodeSoftPayload(_ data: Data, url: URL) throws -> Data {
        // Plain JSON only — gzip / Compression path removed (failed to compile on iOS).
        _ = url
        return data
    }

    private static let htdsPartKeys = ["bloom","stem","leaf","bee","dew","grass","butterfly","stone","soil","cloth","base","shadow"]
    private static let htdsLayoutKeys = ["blooms","stems","leaves","bees","dew","grass","butterfly","stone","soil","cloth","base","shadow"]

    /// Compact Soft tip catalog (magic `HTDS`, little-endian). See DensifyData/manifest.json.
    private static func decodeHTDS(_ data: Data, url: URL) throws -> [Tip] {
        guard data.count >= 10, data.prefix(4) == Data("HTDS".utf8) else {
            throw NSError(domain: "DensifySoft", code: 1, userInfo: [NSLocalizedDescriptionKey: "bad HTDS magic \(url.lastPathComponent)"])
        }
        let version: UInt16 = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 4, as: UInt16.self) }
        let count: UInt32 = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 6, as: UInt32.self) }
        guard version == 1 else {
            throw NSError(domain: "DensifySoft", code: 2, userInfo: [NSLocalizedDescriptionKey: "unsupported HTDS v\(version)"])
        }
        var offset = 10
        var tips: [Tip] = []
        tips.reserveCapacity(Int(count))
        for _ in 0..<Int(count) {
            let id = try readHTDSString(data, &offset)
            let place = try readHTDSString(data, &offset)
            let prefix = try readHTDSString(data, &offset)
            var parts: [String: Tip.Part] = [:]
            for key in htdsPartKeys {
                let name = try readHTDSString(data, &offset)
                guard offset + 36 <= data.count else { throw NSError(domain: "DensifySoft", code: 3, userInfo: nil) }
                let floats: [Float] = (0..<9).map { i in
                    data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + i * 4, as: Float.self) }
                }
                offset += 36
                let rgba = floats[0..<4].map { Double(clamp01($0)) }
                let roughness = Double(clamp01(floats[4]))
                let radius = Double(min(2, max(0.001, floats[5])))
                let scale = [Double(clampScale(floats[6])), Double(clampScale(floats[7])), Double(clampScale(floats[8]))]
                parts[key] = Tip.Part(name: name, rgba: rgba, roughness: roughness, radius: radius, scale: scale)
            }
            var layout: [String: Tip.Layout] = [:]
            for key in htdsLayoutKeys {
                guard offset + 24 <= data.count else { throw NSError(domain: "DensifySoft", code: 4, userInfo: nil) }
                let layoutCount: UInt16 = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset, as: UInt16.self) }
                let cols: UInt16 = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 2, as: UInt16.self) }
                let y: Float = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 4, as: Float.self) }
                let ox0: Float = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 8, as: Float.self) }
                let oxStep: Float = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 12, as: Float.self) }
                let oz0: Float = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 16, as: Float.self) }
                let ozStep: Float = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset + 20, as: Float.self) }
                offset += 24
                layout[key] = Tip.Layout(
                    count: Int(min(64, layoutCount)),
                    y: min(20, max(-5, y)),
                    ox0: min(30, max(-30, ox0)),
                    oxStep: min(5, max(-5, oxStep)),
                    oz0: min(30, max(-30, oz0)),
                    ozStep: min(5, max(-5, ozStep)),
                    cols: Int(min(16, max(1, cols)))
                )
            }
            tips.append(Tip(id: id, place: place, prefix: prefix, parts: parts, layout: layout))
        }
        return tips
    }

    private static func readHTDSString(_ data: Data, _ offset: inout Int) throws -> String {
        guard offset + 2 <= data.count else {
            throw NSError(domain: "DensifySoft", code: 5, userInfo: nil)
        }
        let len: UInt16 = data.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: offset, as: UInt16.self) }
        offset += 2
        guard offset + Int(len) <= data.count else {
            throw NSError(domain: "DensifySoft", code: 6, userInfo: nil)
        }
        let slice = data.subdata(in: offset..<(offset + Int(len)))
        offset += Int(len)
        return String(data: slice, encoding: .utf8) ?? ""
    }

    private static func clamp01(_ v: Float) -> Float { min(1, max(0, v)) }
    private static func clampScale(_ v: Float) -> Float { min(8, max(0.01, v)) }



    
    private static let groupKeys: [(layoutKey: String, partKey: String, suffix: String)] = [
        ("blooms", "bloom", "Blooms"),
        ("stems", "stem", "Stems"),
        ("leaves", "leaf", "Leaves"),
        ("bees", "bee", "Bees"),
        ("dew", "dew", "Dew"),
        ("grass", "grass", "Grass"),
        ("butterfly", "butterfly", "Butterfly"),
        ("stone", "stone", "Stone"),
        ("soil", "soil", "Soil"),
        ("cloth", "cloth", "Cloth"),
        ("base", "base", "Base"),
        ("shadow", "shadow", "Shadow"),
    ]

    /// Builds a tip's `ht<prefix><Group>` nodes; part positions are `origin + (ox, y, oz)`.
    /// `skip` is asked per group name before building (ranch de-dupes by prefix).
    /// `maxCount` / `omitLayoutKeys` / `sphereSegments` support streaming LOD.
    static func buildGroups(
        for tip: Tip,
        origin: SCNVector3,
        skip: (String) -> Bool = { _ in false },
        maxCount: Int? = nil,
        omitLayoutKeys: Set<String> = [],
        sphereSegments: Int = 12
    ) -> [SCNNode] {
        var out: [SCNNode] = []
        for g in groupKeys {
            if omitLayoutKeys.contains(g.layoutKey) { continue }
            guard let layout = tip.layout[g.layoutKey], let part = tip.parts[g.partKey] else { continue }
            let groupName = "ht\(tip.prefix)\(g.suffix)"
            if skip(groupName) { continue }
            let group = SCNNode()
            group.name = groupName
            let layoutCount = layout.resolvedCount
            let count = max(0, maxCount.map { min(layoutCount, $0) } ?? layoutCount)
            let ox0 = layout.resolvedOx0
            let oxStep = layout.resolvedOxStep
            let oz0 = layout.resolvedOz0
            let ozStep = layout.resolvedOzStep
            let y = min(0.35, max(0.0, layout.resolvedY))
            // Authored grids with large steps + flat discs looked like giant rings; keep a
            // tight jittered clump around the tip origin instead of long ring arcs.
            let spread: Float = 0.22
            for i in 0..<count {
                let node = GeometryKit3D.densifySoftPart(
                    name: part.name,
                    rgba: part.rgba,
                    roughness: part.roughness,
                    radius: part.radius,
                    scale: part.scale,
                    index: i,
                    sphereSegments: sphereSegments
                )
                let ox: Float
                let oz: Float
                if count <= 1 {
                    ox = ox0 * 0.15
                    oz = oz0 * 0.15
                } else {
                    let ang = Float(i) * 2.399963  // golden-angle clump, not a hollow ring
                    let rad = spread * sqrt(Float(i + 1) / Float(count))
                    ox = rad * cos(ang)
                    oz = rad * sin(ang)
                }
                // Keep a whisper of authored offset so hubs don't stack on one point.
                node.position = SCNVector3(
                    origin.x + ox + ox0 * 0.05 + oxStep * 0.02,
                    origin.y + y,
                    origin.z + oz + oz0 * 0.05 + ozStep * 0.02
                )
                group.addChildNode(node)
            }
            out.append(group)
        }
        return out
    }
}

extension GeometryKit3D {
    /// Runtime factory replacing densify-generated soft*Bloom/Stem/… Swift methods.
    static func densifySoftPart(
        name: String,
        rgba: [Double],
        roughness: Double,
        radius: Double,
        scale: [Double],
        index: Int,
        sphereSegments: Int = 12
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "\(name)-\(index)"
        // Cap radius — authored 0.5+ with flat Y-scale read as giant translucent rings
        // on ranch first-look (46321458338 Soft tips ~45% shot).
        let safeRadius = min(0.08, max(0.004, radius))
        let geo = SCNSphere(radius: CGFloat(safeRadius))
        geo.segmentCount = max(6, min(10, sphereSegments))
        let sphere = SCNNode(geometry: geo)
        var sx = min(1.35, max(0.15, scale.count > 0 ? Float(scale[0]) : 1.0))
        var sy = min(1.35, max(0.15, scale.count > 1 ? Float(scale[1]) : 1.0))
        var sz = min(1.35, max(0.15, scale.count > 2 ? Float(scale[2]) : 1.0))
        // Half of HTDS scales are pancakes (sy ≪ sx) → ring/torus silhouettes. Keep clumps plump.
        let minXZ = min(sx, sz)
        if sy < minXZ * 0.75 { sy = minXZ * 0.85 }
        sphere.scale = SCNVector3(sx, sy, sz)
        var r = min(1, max(0, rgba.count > 0 ? rgba[0] : 0.5))
        var g = min(1, max(0, rgba.count > 1 ? rgba[1] : 0.45))
        var b = min(1, max(0, rgba.count > 2 ? rgba[2] : 0.35))
        // Opaque only — translucent soft discs stacked into fake washer rings.
        let a: Double = 1
        if r >= 0.85 && g >= 0.85 && b >= 0.85 {
            r = 0.32; g = 0.48; b = 0.26
        }
        sphere.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: CGFloat(r), green: CGFloat(g), blue: CGFloat(b), alpha: CGFloat(a)),
            roughness: CGFloat(max(0.55, min(1.0, roughness)))
        )
        sphere.castsShadow = false
        root.addChildNode(sphere)
        return root
    }
}
