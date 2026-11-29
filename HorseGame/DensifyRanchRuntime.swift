import Foundation
import SceneKit
import UIKit

/// Loads Ranch washer densify props from every `DensifyData/ranch_washers.<stream>.bin`
/// shard (and legacy `ranch_washers.bin`) and rebuilds former add*Washer accents.
enum DensifyRanchRuntime {
    static let streamIds = ["ht", "worldmap", "opening", "htart"]

    private static let recordSize = 32
    private static let headerSize = 10 // magic(4)+version(u16)+count(u32)

    private static let places: [String] = [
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

    static func applyWashers(to root: SCNNode) {
        let shards = washerShardURLs()
        if shards.isEmpty {
            assertionFailure("no DensifyData ranch_washers.<stream>.bin shards in bundle")
            return
        }
        for url in shards {
            applyWasherFile(url, to: root)
        }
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

    private static func applyWasherFile(_ url: URL, to root: SCNNode) {
        guard let data = try? Data(contentsOf: url), data.count >= headerSize else { return }
        let magic = String(data: data.prefix(4), encoding: .ascii) ?? ""
        guard magic == "HTDW" else {
            assertionFailure("\(url.lastPathComponent) bad magic \(magic)")
            return
        }
        let version: UInt16 = data.subdata(in: 4..<6).withUnsafeBytes {
            UInt16(littleEndian: $0.load(as: UInt16.self))
        }
        guard version == 1 else {
            assertionFailure("\(url.lastPathComponent) unsupported version \(version)")
            return
        }
        let count: UInt32 = data.subdata(in: 6..<10).withUnsafeBytes {
            UInt32(littleEndian: $0.load(as: UInt32.self))
        }
        let need = headerSize + Int(count) * recordSize
        guard data.count >= need else { return }

        for i in 0..<Int(count) {
            let o = headerSize + i * recordSize
            applyRecord(data.subdata(in: o..<(o + recordSize)), to: root)
        }
    }

    private static func applyRecord(_ rec: Data, to root: SCNNode) {
        let placeId = Int(rec[0])
        let matKind = Int(rec[1])
        let paletteId = Int(rec[2])
        let flags = Int(rec[3])
        let roughness = rec.readF32(4)
        let metalness = rec.readF32(8)
        let ring = rec.readF32(12)
        let pipe = rec.readF32(16)
        let ox = rec.readF32(20)
        let oy = rec.readF32(24)
        let oz = rec.readF32(28)

        guard placeId >= 0, placeId < places.count else { return }
        let placeName = places[placeId]
        let worldPlace: WorldPlace
        if let p = WorldPlace(rawValue: placeName) {
            worldPlace = p
        } else if let aliased = placeAlias[placeName] {
            worldPlace = aliased
        } else {
            return
        }
        let origin = WorldCoords3D.place(worldPlace)
        let paletteName = (paletteId >= 0 && paletteId < palettes.count) ? palettes[paletteId] : "stone"
        let color = paletteColor(paletteName)
        let material: SCNMaterial
        switch matKind {
        case 2:
            material = Materials3D.matte(color, roughness: CGFloat(roughness))
        case 3:
            material = Materials3D.wood(color)
        case 4:
            material = Materials3D.foliage(color)
        case 5:
            material = Materials3D.hay()
        default:
            material = Materials3D.satin(
                color,
                roughness: CGFloat(roughness),
                metalness: CGFloat(metalness)
            )
        }

        let node: SCNNode
        if pipe <= 0 {
            node = SCNNode(geometry: SCNSphere(radius: CGFloat(ring)))
        } else {
            node = SCNNode(geometry: SCNTorus(ringRadius: CGFloat(ring), pipeRadius: CGFloat(pipe)))
        }
        node.geometry?.firstMaterial = material
        node.position = SCNVector3(origin.x + ox, origin.y + oy, origin.z + oz)
        node.castsShadow = (flags & 1) != 0
        node.name = "htDensifyWasher"
        root.addChildNode(node)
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
