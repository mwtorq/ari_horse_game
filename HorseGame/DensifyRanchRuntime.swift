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

    /// Ranch: every stream shard except `nyc` + `worldmap`.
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

    /// Ranch washers with resolved world positions (excludes `nyc` + `worldmap`). Safe to call off the main thread.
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

    /// Sphere (pipe ≤ 0) or torus with the record's material; `sizeScale` scales ring/pipe radii. Unpositioned.
    static func makeWasherNode(_ r: WasherRecord, sizeScale: Float = 1) -> SCNNode {
        let paletteName = (r.paletteId >= 0 && r.paletteId < palettes.count) ? palettes[r.paletteId] : "stone"
        let color = paletteColor(paletteName)
        let material: SCNMaterial
        switch r.matKind {
        case 2:
            material = Materials3D.matte(color, roughness: CGFloat(r.roughness))
        case 3:
            material = Materials3D.wood(color)
        case 4:
            material = Materials3D.foliage(color)
        case 5:
            material = Materials3D.hay()
        default:
            material = Materials3D.satin(
                color,
                roughness: CGFloat(r.roughness),
                metalness: CGFloat(r.metalness)
            )
        }
        let ring = CGFloat(min(2.5, max(0.001, r.ringRadius * sizeScale)))
        let pipe = CGFloat(min(1.0, max(0.0, r.pipeRadius * sizeScale)))
        let node: SCNNode
        if r.pipeRadius <= 0 {
            node = SCNNode(geometry: SCNSphere(radius: ring))
        } else {
            node = SCNNode(geometry: SCNTorus(ringRadius: ring, pipeRadius: pipe))
        }
        node.geometry?.firstMaterial = material
        node.castsShadow = r.castsShadow
        node.name = "htDensifyWasher"
        return node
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

    private static func paletteColor(_ name: String) -> UIColor {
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
