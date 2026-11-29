import Foundation
import SceneKit
import UIKit

/// Loads Ranch washer densify props from every `DensifyData/ranch_washers.<stream>.bin`
/// shard (and legacy `ranch_washers.bin`) and rebuilds former add*Washer accents.
enum DensifyRanchRuntime {
    static let streamIds = ["ht", "worldmap", "opening", "htart", "nyc"]

    private static let recordSize = 32
    private static let headerSize = 10 // magic(4)+version(u16)+count(u32)

    /// place_id → name (format v1 table, ids 0–31).
    static let places: [String] = [
        "house", "barn", "pasture", "washRack", "lawn", "townPlaza",
        "maryTreats", "garyTack", "rayBoutique", "markEquipment", "frankGarden",
        "rosaHorses", "juanBreeding", "jumpArena", "dressageArena", "barrelArena",
        "raceTrack", "wildMeadow", "beach", "forest", "orchard", "gardenPlots", "well",
        // aliases (format v1)
        "town", "plaza", "garden", "jumpCourse", "oliviaStable",
        "rosaStable", "juanStable", "frankStable", "cave",
    ]

    private static let placeAlias: [String: WorldPlace] = [
        "town": .townPlaza,
        "plaza": .townPlaza,
        "garden": .gardenPlots,
        "jumpCourse": .jumpArena,
        "oliviaStable": .dressageArena,
        "rosaStable": .rosaHorses,
        "juanStable": .juanBreeding,
        "frankStable": .frankGarden,
        "cave": .forest,
    ]

    private static let palettes: [String] = [
        "stone", "bark", "ochre", "dirt", "terracotta", "cream", "sageDeep",
        "woodLight", "sage", "meadow", "wood", "sand", "rock",
    ]

    /// One decoded 32-byte washer record (format v1).
    struct WasherRecord {
        var placeId: Int
        var matKind: Int
        var paletteId: Int
        var flags: Int
        var roughness: Float
        var metalness: Float
        var ringRadius: Float
        var pipeRadius: Float
        var offset: SCNVector3

        var castsShadow: Bool { (flags & 1) != 0 }
    }

    /// Ranch: every stream shard except `nyc` / `worldmap` / `opening`.
    /// Parses and attaches asynchronously via `DensifyStreamer` (never blocks the main thread).
    static func applyWashers(to root: SCNNode) {
        guard !DensifyGate.isOff else { return }
        let shards = washerShardURLs().filter { !DensifySoftRuntime.ranchExcludedStreams.contains(streamId(ofShard: $0)) }
        if shards.isEmpty {
            NSLog("[densify] no ranch washer shards in bundle (non-fatal)")
            return
        }
        let host = SCNNode()
        host.name = "htDensifyWashers"
        root.addChildNode(host)
        DensifyStreamer.shared.startRanchWashers(into: host, focus: WorldCoords3D.place(.pasture))
    }

    /// Decoded records from one stream's `ranch_washers.<stream>.bin` (empty when absent or invalid).
    static func records(stream: String) -> [WasherRecord] {
        var out: [WasherRecord] = []
        for url in washerShardURLs() where streamId(ofShard: url) == stream {
            forEachRecord(in: url) { out.append($0) }
        }
        return out
    }

    /// Ranch washers with resolved world positions (excludes `nyc` / `worldmap` / `opening`). Safe to call off the main thread.
    static func loadPlacedRanchRecords() -> [(WasherRecord, world: SCNVector3)] {
        var out: [(WasherRecord, world: SCNVector3)] = []
        let shards = washerShardURLs().filter { !DensifySoftRuntime.ranchExcludedStreams.contains(streamId(ofShard: $0)) }
        for url in shards {
            forEachRecord(in: url) { r in
                guard let world = worldPosition(for: r) else { return }
                out.append((r, world: world))
            }
        }
        return out
    }

    private static func worldPosition(for r: WasherRecord) -> SCNVector3? {
        guard r.placeId >= 0, r.placeId < places.count else { return nil }
        let placeName = places[r.placeId]
        let worldPlace: WorldPlace
        if let p = WorldPlace(rawValue: placeName) {
            worldPlace = p
        } else if let aliased = placeAlias[placeName] {
            worldPlace = aliased
        } else {
            return nil
        }
        let origin = WorldCoords3D.place(worldPlace)
        return SCNVector3(origin.x + r.offset.x, origin.y + r.offset.y, origin.z + r.offset.z)
    }

    /// `ranch_washers.ht.bin` → `ht`; legacy `ranch_washers.bin` → "".
    static func streamId(ofShard url: URL) -> String {
        let parts = url.deletingPathExtension().lastPathComponent.split(separator: ".")
        return parts.count >= 2 ? String(parts[1]) : ""
    }

    /// Immersive ranch density cap — HTDW `ht` alone is 604k records; literal SCNTorus
    /// per record covered the pasture in giant multicolored rings (46319241319).
    /// Worldmap already treats washers as ground-cover blobs (`washerBudget` / octahedra).
    static let ranchWasherBudget = 14_000

    /// Shared flat pebble prototypes (one per palette) — HTDW ring/pipe describe splat size,
    /// not literal torus geometry (see DensifyWorldMapRuntime washer blobs).
    private enum SharedWasherKit {
        static let unitRadius: Float = 0.02
        static let materials: [SCNMaterial] = {
            palettes.map { name in
                let m = SCNMaterial()
                m.lightingModel = .lambert
                m.diffuse.contents = paletteColor(name)
                m.metalness.contents = NSNumber(value: 0.0)
                m.roughness.contents = NSNumber(value: 0.92)
                m.isDoubleSided = false
                return m
            }
        }()
        static let prototypes: [SCNNode] = {
            materials.enumerated().map { idx, mat in
                let geo = SCNSphere(radius: CGFloat(unitRadius))
                geo.segmentCount = 6
                geo.firstMaterial = mat
                let n = SCNNode(geometry: geo)
                n.name = "htDensifyWasher"
                n.castsShadow = false
                // Flatten into a ground speck (washer → cover blob, not a donut).
                n.scale = SCNVector3(1, 0.28, 1)
                return n
            }
        }()
    }

    /// Ground-cover blob cloned from a shared palette prototype. Unpositioned.
    static func makeWasherNode(_ r: WasherRecord, sizeScale: Float = 1) -> SCNNode {
        let idx = (r.paletteId >= 0 && r.paletteId < SharedWasherKit.prototypes.count) ? r.paletteId : 0
        let node = SharedWasherKit.prototypes[idx].clone()
        // Authored ring radii are ~0.01–0.03 (ht) or ~0.04–0.18 (opening) — keep as speckles.
        let ring = max(0.006, min(0.06, r.ringRadius * sizeScale))
        let s = ring / SharedWasherKit.unitRadius
        node.scale = SCNVector3(s, s * 0.28, s)
        node.castsShadow = false
        node.name = "htDensifyWasher"
        return node
    }

    /// Subsample placed washers to `ranchWasherBudget` with stable stride.
    static func budgetPlacedRecords(
        _ placed: [(WasherRecord, world: SCNVector3)],
        budget: Int = ranchWasherBudget
    ) -> [(WasherRecord, world: SCNVector3)] {
        guard placed.count > budget, budget > 0 else { return placed }
        let stride = max(1, (placed.count + budget - 1) / budget)
        var out: [(WasherRecord, world: SCNVector3)] = []
        out.reserveCapacity(min(placed.count, budget + 8))
        var i = 0
        while i < placed.count && out.count < budget {
            out.append(placed[i])
            i += stride
        }
        return out
    }

    private static func washerShardURLs() -> [URL] {
        var urls: [URL] = []
        let bundle = Bundle.main
        for stream in streamIds {
            let base = "ranch_washers.\(stream)"
            if let url = bundle.url(forResource: base, withExtension: "bin", subdirectory: "DensifyData")
                ?? bundle.url(forResource: base, withExtension: "bin") {
                urls.append(url)
            }
        }
        if urls.isEmpty {
            if let legacy = bundle.url(forResource: "ranch_washers", withExtension: "bin", subdirectory: "DensifyData")
                ?? bundle.url(forResource: "ranch_washers", withExtension: "bin") {
                urls.append(legacy)
            }
        }
        return urls.sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    private static func forEachRecord(in url: URL, _ body: (WasherRecord) -> Void) {
        guard let data = try? Data(contentsOf: url), data.count >= headerSize else { return }
        let magic = String(data: data.prefix(4), encoding: .ascii) ?? ""
        guard magic == "HTDW" else {
            DensifyGate.disableForError("\(url.lastPathComponent) bad magic \(magic)")
            return
        }
        let version: UInt16 = data.subdata(in: 4..<6).withUnsafeBytes {
            UInt16(littleEndian: $0.load(as: UInt16.self))
        }
        guard version == 1 else {
            DensifyGate.disableForError("\(url.lastPathComponent) unsupported version \(version)")
            return
        }
        let count: UInt32 = data.subdata(in: 6..<10).withUnsafeBytes {
            UInt32(littleEndian: $0.load(as: UInt32.self))
        }
        let need = headerSize + Int(count) * recordSize
        guard data.count >= need else { return }

        for i in 0..<Int(count) {
            let o = headerSize + i * recordSize
            body(parseRecord(data.subdata(in: o..<(o + recordSize))))
        }
    }

    private static func parseRecord(_ rec: Data) -> WasherRecord {
        WasherRecord(
            placeId: Int(rec[0]),
            matKind: Int(rec[1]),
            paletteId: Int(rec[2]),
            flags: Int(rec[3]),
            roughness: rec.readF32(4),
            metalness: rec.readF32(8),
            ringRadius: rec.readF32(12),
            pipeRadius: rec.readF32(16),
            offset: SCNVector3(rec.readF32(20), rec.readF32(24), rec.readF32(28))
        )
    }

    static func paletteColor(_ name: String) -> UIColor {
        switch name {
        case "bark": return RanchPalette.bark
        case "ochre": return RanchPalette.ochre
        case "dirt": return RanchPalette.dirt
        case "terracotta": return RanchPalette.terracotta
        case "cream": return RanchPalette.cream
        case "sageDeep": return RanchPalette.sageDeep
        case "woodLight": return RanchPalette.woodLight
        case "sage": return RanchPalette.sage
        case "meadow": return RanchPalette.meadow
        case "wood": return RanchPalette.wood
        case "sand": return RanchPalette.sand
        case "rock": return RanchPalette.stone
        default: return RanchPalette.stone
        }
    }
}

private extension Data {
    func readF32(_ offset: Int) -> Float {
        subdata(in: offset..<(offset + 4)).withUnsafeBytes {
            Float(bitPattern: UInt32(littleEndian: $0.load(as: UInt32.self)))
        }
    }
}
