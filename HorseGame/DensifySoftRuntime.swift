import Foundation
import SceneKit
import UIKit

/// Loads Soft densify tips from every `DensifyData/soft_tips.*.json` shard
/// (`soft_tips.<stream>.json` or multi-part `soft_tips.<stream>.pNN.json`, each ≤40MB).
enum DensifySoftRuntime {
    /// Densify stream ids — workers write soft_tips.<stream>.pNN.json parts (≤40MB each).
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

    private static var cachedTipsByShard: [String: [Tip]] = [:]
    private static let cacheLock = NSLock()

    /// Ranch: every stream shard (and legacy `soft_tips.json`) except `nyc`.
    /// Parses and attaches asynchronously via `DensifyStreamer` (never blocks the main thread).
    static func applyAll(on root: SCNNode) {
        guard !DensifyGate.isOff else { return }
        let host = SCNNode()
        host.name = "htDensifySoft"
        root.addChildNode(host)
        DensifyStreamer.shared.startRanchSoft(into: host, focus: WorldCoords3D.place(.pasture))
    }

    /// Background-safe ranch tip catalog (excludes `nyc`).
    static func loadRanchTips() -> [Tip] {
        loadTips(where: { $0 != nycStream })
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
                let json = try decodeSoftPayload(raw, url: url)
                let decoded = try JSONDecoder().decode([Tip].self, from: json)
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
        // Multi-part + single-file: every DensifyData/soft_tips.*.json
        // (soft_tips.<stream>.json or soft_tips.<stream>.p00.json, …).
        if let all = bundle.urls(forResourcesWithExtension: "json", subdirectory: "DensifyData") {
            urls.append(contentsOf: all.filter { $0.lastPathComponent.hasPrefix("soft_tips.") })
        }
        if urls.isEmpty, let all = bundle.urls(forResourcesWithExtension: "json", subdirectory: nil) {
            urls.append(contentsOf: all.filter { $0.lastPathComponent.hasPrefix("soft_tips.") })
        }
        // Contiguous p00… parts + unpartitioned name (Bundle lookup when folder enum misses).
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
        return urls.sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    private static func decodeSoftPayload(_ data: Data, url: URL) throws -> Data {
        // Plain JSON only — gzip / Compression path removed (failed to compile on iOS).
        _ = url
        return data
    }

    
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
            let col = layout.resolvedCols
            let layoutCount = layout.resolvedCount
            let count = max(0, maxCount.map { min(layoutCount, $0) } ?? layoutCount)
            let ox0 = layout.resolvedOx0
            let oxStep = layout.resolvedOxStep
            let oz0 = layout.resolvedOz0
            let ozStep = layout.resolvedOzStep
            let y = layout.resolvedY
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
                if col == 4 && (oxStep != 0 || ozStep != 0) && layoutCount > 1 {
                    ox = ox0 + Float(i % 4) * oxStep
                    oz = oz0 + Float(i / 4) * ozStep
                } else if oxStep != 0 || ozStep != 0 {
                    ox = ox0 + Float(i) * oxStep
                    oz = oz0 + Float(i) * ozStep
                } else {
                    ox = ox0
                    oz = oz0
                }
                node.position = SCNVector3(origin.x + ox, origin.y + y, origin.z + oz)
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
        let geo = SCNSphere(radius: CGFloat(radius))
        geo.segmentCount = max(6, sphereSegments)
        let sphere = SCNNode(geometry: geo)
        let sx = scale.count > 0 ? Float(scale[0]) : 1.2
        let sy = scale.count > 1 ? Float(scale[1]) : 0.55
        let sz = scale.count > 2 ? Float(scale[2]) : 1.2
        sphere.scale = SCNVector3(sx, sy, sz)
        let r = rgba.count > 0 ? CGFloat(rgba[0]) : 0.5
        let g = rgba.count > 1 ? CGFloat(rgba[1]) : 0.45
        let b = rgba.count > 2 ? CGFloat(rgba[2]) : 0.35
        let a = rgba.count > 3 ? CGFloat(rgba[3]) : 1
        sphere.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: r, green: g, blue: b, alpha: a),
            roughness: CGFloat(roughness)
        )
        sphere.castsShadow = false
        root.addChildNode(sphere)
        return root
    }
}
