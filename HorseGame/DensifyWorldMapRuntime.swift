import Foundation
import SceneKit
import UIKit
import simd

/// Applies the `worldmap` densify stream (`DensifyData/soft_tips.worldmap.bin` (HTDS) / legacy JSON,
/// `DensifyData/ranch_washers.worldmap.bin`) to the SceneKit world map.
///
/// Records are authored in ranch space (`place` = `WorldPlace` / v1 alias, offsets ≈ 0.5 m,
/// radii ≈ 0.05 m). Each record maps onto the vast map like this (densify-worldmap-anchors spec):
/// 1. `place` / `place_id` → a map scatter region (`Region`), e.g. `beach` → every sea beach.
/// 2. FNV-1a of the tip id (washers: place id + record index) picks a deterministic point in that
///    region's sample pool, plus up to `jitterRadius` meters of hash jitter.
/// 3. Record offsets × `offsetScale`, radii × `tipSizeScale` / `washerSizeScale`; blobs rest on the terrain.
/// 4. LOD keeps the mesh inside `blobBudget`: every layout instance → one blob per part channel →
///    one count-weighted clump per tip (→ stride sampling only if tips alone exceed the budget).
enum DensifyWorldMapRuntime {
    static let stream = "worldmap"
    static let offsetScale: Float = 30
    static let tipSizeScale: Float = 30
    static let washerSizeScale: Float = 20
    static let jitterRadius: Float = 14
    static let blobBudget = 160_000
    static let washerBudget = 140_000

    struct Stats {
        var tips = 0
        var instances = 0
        var tipBlobs = 0
        var washers = 0
        var washerBlobs = 0
        var unresolved = 0
        var lod = "none"

        var summary: String {
            if tips == 0 && washers == 0 { return "Densify worldmap · no worldmap shards bundled" }
            return "Densify worldmap · \(tips) tips · \(washers) washers · LOD \(lod)"
        }
    }

    // MARK: - Mapping: record place → map scatter region

    enum Region: Int, CaseIterable {
        case seaBeaches
        case prairie
        case townOutskirts
        case homeRanch
        case normalForest
        case caveRidge
        case showsEast
        case trackWest

        var center: SIMD2<Float> {
            switch self {
            case .seaBeaches: return SIMD2(-1800, 0)
            case .prairie: return WorldMapLayout3D.position(of: .wildMeadow)
            case .townOutskirts: return WorldMapLayout3D.townCenter
            case .homeRanch: return SIMD2(0, 0)
            case .normalForest: return WorldMapAnchor.forest.center
            case .caveRidge: return WorldMapAnchor.cave.center
            case .showsEast: return WorldMapAnchor.showsEast.center
            case .trackWest: return WorldMapAnchor.trackWest.center
            }
        }

        /// Sampling annulus (meters).
        var radii: (inner: Float, outer: Float) {
            switch self {
            case .seaBeaches: return (0, 3700)
            case .prairie: return (0, 650)
            case .townOutskirts: return (80, 480)
            case .homeRanch: return (60, 220)
            case .normalForest: return (0, 380)
            case .caveRidge: return (30, 160)
            case .showsEast: return (30, 140)
            case .trackWest: return (70, 200)
            }
        }

        func accepts(_ p: SIMD2<Float>) -> Bool {
            let water = WorldMapTerrain.waterSigned(p.x, p.y)
            if self == .seaBeaches {
                let sea = WorldMapTerrain.seaSigned(p.x, p.y)
                return sea > 4 && sea < 110 && water > 4 && p.x < 400
                    && WorldMapTerrain.cityMask(p.x, p.y) < 0.01 && WorldMapTerrain.tundraMask(p.x, p.y) < 0.1
            }
            guard water > 12, WorldMapTerrain.desertMask(p.x, p.y) < 0.1,
                  WorldMapTerrain.tundraMask(p.x, p.y) < 0.2, WorldMapTerrain.cityMask(p.x, p.y) < 0.01 else { return false }
            switch self {
            case .normalForest: return WorldMapTerrain.forestMask(p.x, p.y) > 0.35
            case .townOutskirts, .prairie:
                return Region.keepOut.allSatisfy { simd_length(p - $0.p) > $0.r }
            default: return true
            }
        }

        /// Buildings / arenas the scatter must not cover (the town wall and venues stay readable).
        private static let keepOut: [(p: SIMD2<Float>, r: Float)] = [
            (SIMD2(0, 0), 70), (WorldMapLayout3D.townCenter, 76), (SIMD2(736, -36), 45),
            (SIMD2(-160, 580), 90), (SIMD2(980, 760), 70), (SIMD2(920, -640), 70),
        ]
    }

    /// v1 `place_id` table (densify-data-format §2): 0–22 `WorldPlace.allCases`, 23–31 aliases.
    static let v1PlaceNames: [String] = WorldPlace.allCases.map(\.rawValue) + [
        "town", "plaza", "garden", "jumpCourse", "oliviaStable", "rosaStable", "juanStable", "frankStable", "cave",
    ]

    static func region(forPlace name: String) -> Region? {
        switch name {
        case "town", "plaza": return .townOutskirts
        case "garden": return .homeRanch
        case "jumpCourse", "oliviaStable": return .showsEast
        case "rosaStable", "juanStable", "frankStable": return .townOutskirts
        case "cave": return .caveRidge
        default: break
        }
        guard let place = WorldPlace(rawValue: name) else { return nil }
        switch place {
        case .beach: return .seaBeaches
        case .wildMeadow: return .prairie
        case .forest: return .normalForest
        case .jumpArena, .dressageArena: return .showsEast
        case .barrelArena, .raceTrack: return .trackWest
        case .townPlaza, .maryTreats, .garyTack, .rayBoutique, .markEquipment, .frankGarden, .rosaHorses, .juanBreeding:
            return .townOutskirts
        case .house, .barn, .pasture, .washRack, .lawn, .orchard, .gardenPlots, .well:
            return .homeRanch
        }
    }

    static func region(forWasherPlaceId id: Int) -> Region? {
        guard id >= 0, id < v1PlaceNames.count else { return nil }
        return region(forPlace: v1PlaceNames[id])
    }

    /// 2048 deterministic accepted points per region.
    final class Pools {
        private var pools: [Region: [SIMD2<Float>]] = [:]

        func point(in region: Region, key: UInt64) -> SIMD2<Float> {
            let pool = self.pool(region)
            guard !pool.isEmpty else { return region.center }
            let base = pool[Int(key % UInt64(pool.count))]
            let angle = Float((key >> 20) & 0xFFFF) / 65535 * 2 * .pi
            let r = Float((key >> 40) & 0xFFFF) / 65535 * DensifyWorldMapRuntime.jitterRadius
            return base + SIMD2(cos(angle), sin(angle)) * r
        }

        private func pool(_ region: Region) -> [SIMD2<Float>] {
            if let cached = pools[region] { return cached }
            var rng = WorldMapRNG(seed: UInt64(region.rawValue + 1) * 104_729)
            let (inner, outer) = region.radii
            var points: [SIMD2<Float>] = []
            var tries = 0
            while points.count < 2048 && tries < 400_000 {
                tries += 1
                let a = rng.range(0, 2 * .pi)
                let t = rng.next()
                let r = sqrt(inner * inner + (outer * outer - inner * inner) * t)
                let p = region.center + SIMD2(cos(a), sin(a)) * r
                if region.accepts(p) { points.append(p) }
            }
            pools[region] = points
            return points
        }
    }

    static func fnv1a(_ text: String) -> UInt64 {
        var h: UInt64 = 0xcbf29ce484222325
        for b in text.utf8 {
            h ^= UInt64(b)
            h = h &* 0x100000001b3
        }
        return h
    }

    // MARK: - Shard reading (tolerant: `cols` / fields may be omitted)

    private struct MapTip: Decodable {
        struct Part: Decodable {
            var rgba: [Double]?
            var radius: Double?
            var scale: [Double]?
        }

        struct Layout: Decodable {
            var count: Int?
            var y: Float?
            var ox0: Float?
            var oxStep: Float?
            var oz0: Float?
            var ozStep: Float?
            var cols: Int?
        }

        var id: String
        var place: String
        var prefix: String?
        var parts: [String: Part]
        var layout: [String: Layout]
    }

    private static let channels: [(layoutKey: String, partKey: String)] = [
        ("blooms", "bloom"), ("stems", "stem"), ("leaves", "leaf"), ("bees", "bee"), ("dew", "dew"),
        ("grass", "grass"), ("butterfly", "butterfly"), ("stone", "stone"), ("soil", "soil"),
        ("cloth", "cloth"), ("base", "base"), ("shadow", "shadow"),
    ]

    /// One part channel of a tip, already in ranch-space meters.
    private struct Channel {
        var offsets: [SIMD2<Float>]
        var radii: SIMD3<Float>
        var color: SIMD4<Float>
    }

    private struct CompactTip {
        var key: UInt64
        var region: Region
        var channels: [Channel]
    }

    private static func layoutOffsets(_ l: MapTip.Layout) -> [SIMD2<Float>] {
        let count = max(0, l.count ?? 0)
        let ox0 = l.ox0 ?? 0, oz0 = l.oz0 ?? 0, oxStep = l.oxStep ?? 0, ozStep = l.ozStep ?? 0
        let cols = (l.cols ?? 1) > 0 ? (l.cols ?? 1) : 1
        return (0..<count).map { i in
            if cols == 4 && (oxStep != 0 || ozStep != 0) && count > 1 {
                return SIMD2(ox0 + Float(i % 4) * oxStep, oz0 + Float(i / 4) * ozStep)
            } else if oxStep != 0 || ozStep != 0 {
                return SIMD2(ox0 + Float(i) * oxStep, oz0 + Float(i) * ozStep)
            }
            return SIMD2(ox0, oz0)
        }
    }

    private static func color(_ v: [Double]?) -> SIMD4<Float> {
        let c = v ?? []
        return SIMD4(
            c.count > 0 ? Float(c[0]) : 0.5,
            c.count > 1 ? Float(c[1]) : 0.45,
            c.count > 2 ? Float(c[2]) : 0.35,
            c.count > 3 ? Float(c[3]) : 1
        )
    }

    static func softShardURLs(bundle: Bundle = .main) -> [URL] {
        var urls = bundle.urls(forResourcesWithExtension: "json", subdirectory: "DensifyData") ?? []
        urls += bundle.urls(forResourcesWithExtension: "json", subdirectory: nil) ?? []
        let mine = urls.filter { $0.lastPathComponent.hasPrefix("soft_tips.\(stream).") }
        var seen = Set<String>()
        return mine.filter { seen.insert($0.lastPathComponent).inserted }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    static func washerShardURL(bundle: Bundle = .main) -> URL? {
        let base = "ranch_washers.\(stream)"
        return bundle.url(forResource: base, withExtension: "bin", subdirectory: "DensifyData")
            ?? bundle.url(forResource: base, withExtension: "bin")
    }

    private static func loadTips(stats: inout Stats) -> [CompactTip] {
        var out: [CompactTip] = []
        var seenIds = Set<UInt64>()
        // Prefer bundled HTDS / JSON via the shared Soft runtime decoder.
        let tips = DensifySoftRuntime.tips(stream: stream)
        if tips.isEmpty { stats.unresolved += 1 }
        for tip in tips {
            guard let region = region(forPlace: tip.place) else {
                stats.unresolved += 1
                continue
            }
            let key = fnv1a(tip.id + "|" + tip.prefix)
            guard seenIds.insert(key).inserted else { continue }
            var chans: [Channel] = []
            for ch in channels {
                guard let l = tip.layout[ch.layoutKey], let part = tip.parts[ch.partKey] else { continue }
                let offsets = layoutOffsetsFromSoft(l)
                guard !offsets.isEmpty else { continue }
                let s = part.scale
                let r = Float(min(2, max(0.001, part.radius)))
                let radii = SIMD3<Float>(
                    min(8, max(0.01, s.count > 0 ? Float(s[0]) : 1.2)),
                    min(8, max(0.01, s.count > 1 ? Float(s[1]) : 0.55)),
                    min(8, max(0.01, s.count > 2 ? Float(s[2]) : 1.2))
                ) * r
                let rgba = part.rgba
                chans.append(Channel(offsets: offsets, radii: radii, color: color(rgba)))
                stats.instances += offsets.count
            }
            guard !chans.isEmpty else { continue }
            out.append(CompactTip(key: key, region: region, channels: chans))
        }
        stats.tips = out.count
        return out
    }

    private static func layoutOffsetsFromSoft(_ l: DensifySoftRuntime.Tip.Layout) -> [SIMD2<Float>] {
        let count = l.resolvedCount
        guard count > 0 else { return [] }
        let cols = l.resolvedCols
        let ox0 = l.resolvedOx0
        let oxStep = l.resolvedOxStep
        let oz0 = l.resolvedOz0
        let ozStep = l.resolvedOzStep
        return (0..<count).map { i in
            if cols == 4 && (oxStep != 0 || ozStep != 0) && count > 1 {
                return SIMD2(ox0 + Float(i % 4) * oxStep, oz0 + Float(i / 4) * ozStep)
            } else if oxStep != 0 || ozStep != 0 {
                return SIMD2(ox0 + Float(i) * oxStep, oz0 + Float(i) * ozStep)
            }
            return SIMD2(ox0, oz0)
        }
    }

    private struct Washer {
        var placeId: Int
        var matKind: Int
        var paletteId: Int
        var ring: Float
        var pipe: Float
        var offset: SIMD3<Float>
    }

    private static func loadWashers() -> [Washer] {
        guard let url = washerShardURL(), let data = try? Data(contentsOf: url), data.count >= 10 else { return [] }
        let bytes = [UInt8](data)
        guard bytes[0] == 0x48, bytes[1] == 0x54, bytes[2] == 0x44, bytes[3] == 0x57 else { return [] } // "HTDW"
        func u16(_ o: Int) -> UInt16 { UInt16(bytes[o]) | UInt16(bytes[o + 1]) << 8 }
        func u32(_ o: Int) -> UInt32 {
            UInt32(bytes[o]) | UInt32(bytes[o + 1]) << 8 | UInt32(bytes[o + 2]) << 16 | UInt32(bytes[o + 3]) << 24
        }
        func f32(_ o: Int) -> Float { Float(bitPattern: u32(o)) }
        guard u16(4) == 1 else { return [] }
        let count = Int(u32(6))
        guard bytes.count >= 10 + count * 32 else { return [] }
        var out: [Washer] = []
        out.reserveCapacity(count)
        for i in 0..<count {
            let o = 10 + i * 32
            out.append(Washer(
                placeId: Int(bytes[o]),
                matKind: Int(bytes[o + 1]),
                paletteId: Int(bytes[o + 2]),
                ring: f32(o + 12),
                pipe: f32(o + 16),
                offset: SIMD3(f32(o + 20), f32(o + 24), f32(o + 28))
            ))
        }
        return out
    }

    /// v1 palette (densify-data-format §2) → RanchPalette.
    static func paletteColor(_ id: Int) -> UIColor {
        switch id {
        case 1: return RanchPalette.bark
        case 2: return RanchPalette.ochre
        case 3: return RanchPalette.dirt
        case 4: return RanchPalette.terracotta
        case 5: return RanchPalette.cream
        case 6: return RanchPalette.sageDeep
        case 7: return RanchPalette.woodLight
        case 8: return RanchPalette.sage
        case 9: return RanchPalette.meadow
        case 10: return RanchPalette.wood
        case 11: return RanchPalette.sand
        default: return RanchPalette.stone
        }
    }

    private static func rgba(_ color: UIColor) -> SIMD4<Float> {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        color.getRed(&r, green: &g, blue: &b, alpha: &a)
        return SIMD4(Float(r), Float(g), Float(b), Float(a))
    }

    // MARK: - Build

    /// Builds the stream as two merged vertex-colored meshes under `root` (safe off the main thread).
    @discardableResult
    static func apply(to root: SCNNode) -> Stats {
        var stats = Stats()
        let pools = Pools()
        let tips = loadTips(stats: &stats)
        let channelCount = tips.reduce(0) { $0 + $1.channels.count }

        var soft = WorldMapMesh3D()
        func place(_ base: SIMD2<Float>, _ local: SIMD2<Float>, _ radii: SIMD3<Float>, _ c: SIMD4<Float>) {
            var p = base + local * offsetScale
            if WorldMapTerrain.waterSigned(p.x, p.y) < 2 { p = base }
            let y = WorldMapTerrain.height(p.x, p.y) + radii.y * 0.55
            soft.octahedron(center: SIMD3(p.x, y, p.y), radii: radii, color: c)
            stats.tipBlobs += 1
        }

        if stats.instances <= blobBudget {
            stats.lod = "instances"
            for tip in tips {
                let base = pools.point(in: tip.region, key: tip.key)
                for ch in tip.channels {
                    for o in ch.offsets { place(base, o, ch.radii * tipSizeScale, ch.color) }
                }
            }
        } else if channelCount <= blobBudget {
            stats.lod = "channels"
            for tip in tips {
                let base = pools.point(in: tip.region, key: tip.key)
                for ch in tip.channels {
                    let centroid = ch.offsets.reduce(SIMD2<Float>(0, 0), +) / Float(ch.offsets.count)
                    let spread = sqrt(Float(ch.offsets.count))
                    let radii = ch.radii * tipSizeScale * SIMD3(spread, 1, spread)
                    place(base, centroid, radii, ch.color)
                }
            }
        } else {
            let stride = max(1, Int((Double(tips.count) / Double(blobBudget)).rounded(.up)))
            stats.lod = stride == 1 ? "clumps" : "clumps 1/\(stride)"
            for (i, tip) in tips.enumerated() where i % stride == 0 {
                var weight: Float = 0
                var centroid = SIMD2<Float>(0, 0)
                var radii = SIMD3<Float>(0, 0, 0)
                var c = SIMD4<Float>(0, 0, 0, 0)
                for ch in tip.channels {
                    let n = Float(ch.offsets.count)
                    weight += n
                    centroid += ch.offsets.reduce(SIMD2<Float>(0, 0), +)
                    radii += ch.radii * n
                    c += ch.color * n
                }
                guard weight > 0 else { continue }
                let spread = sqrt(weight) / 2.2
                let clumpRadii = radii / weight * tipSizeScale * SIMD3(spread, 1.2, spread)
                place(pools.point(in: tip.region, key: tip.key), centroid / weight, clumpRadii, c / weight)
            }
        }

        var washerMesh = WorldMapMesh3D()
        let washers = loadWashers()
        stats.washers = washers.count
        let washerStride = max(1, Int((Double(washers.count) / Double(washerBudget)).rounded(.up)))
        for (i, w) in washers.enumerated() where i % washerStride == 0 {
            guard let region = region(forWasherPlaceId: w.placeId) else {
                stats.unresolved += 1
                continue
            }
            let base = pools.point(in: region, key: fnv1a("washer|\(w.placeId)|\(i)"))
            var p = base + SIMD2(w.offset.x, w.offset.z) * offsetScale
            if WorldMapTerrain.waterSigned(p.x, p.y) < 2 { p = base }
            let ring = max(w.ring, 0.01) * washerSizeScale
            let pipe = max(w.pipe, 0) * washerSizeScale
            let radii = pipe > 0
                ? SIMD3<Float>(ring + pipe, max(pipe, ring * 0.2), ring + pipe)
                : SIMD3<Float>(ring, ring * 0.7, ring)
            let c = w.matKind == 5 ? SIMD4<Float>(0.84, 0.72, 0.38, 1) : rgba(paletteColor(w.paletteId))
            let y = WorldMapTerrain.height(p.x, p.y) + radii.y * 0.5 + w.offset.y * offsetScale * 0.1
            washerMesh.octahedron(center: SIMD3(p.x, y, p.y), radii: radii, color: c)
            stats.washerBlobs += 1
        }

        root.childNode(withName: "worldmapDensifySoft", recursively: false)?.removeFromParentNode()
        root.childNode(withName: "worldmapDensifyWashers", recursively: false)?.removeFromParentNode()
        root.addChildNode(soft.makeNode(name: "worldmapDensifySoft"))
        root.addChildNode(washerMesh.makeNode(name: "worldmapDensifyWashers"))
        return stats
    }
}
