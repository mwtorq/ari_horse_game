import Foundation
import SceneKit
import UIKit
import simd

/// Immersive SceneKit world map — vast mainland after `world-map-render.png`
/// (west coast + beaches, SW dunes, SE tundra, NE busy city, NW mer basin via the north cave).
enum WorldMapSCNWorld {
    struct Built {
        let root: SCNNode
        let hubMarkers: [WorldPlace: SCNNode]
        let wildMarkers: [SCNNode]
        let playerMarker: SCNNode
        let densify: DensifyWorldMapRuntime.Stats
    }

    typealias V2 = SIMD2<Float>
    typealias V3 = SIMD3<Float>
    typealias C4 = SIMD4<Float>

    static func ground(_ x: Float, _ z: Float) -> Float { WorldMapTerrain.height(x, z) }

    /// Heavy geometry build; safe off the main thread (attach `root` and call `applyLighting` on main).
    static func build(save: GameSave, playerAt: WorldPlace) -> Built {
        let root = SCNNode()
        root.name = "worldMapRoot"

        root.addChildNode(terrainNode())
        root.addChildNode(waterNode())
        root.addChildNode(roadsNode())
        root.addChildNode(fieldsNode())
        let forests = forestNodes()
        forests.forEach { root.addChildNode($0) }
        root.addChildNode(ranchAndFarmsNode())
        root.addChildNode(townNode())
        root.addChildNode(venuesNode())
        root.addChildNode(landmarksNode())
        root.addChildNode(cityNode())
        root.addChildNode(underwaterNode())

        let densify = DensifyWorldMapRuntime.apply(to: root)

        var markers: [WorldPlace: SCNNode] = [:]
        for place in WorldPlace.allCases {
            let node = hubMarker(place, unlocked: save.canFastTravel(to: place))
            root.addChildNode(node)
            markers[place] = node
        }
        var wilds: [SCNNode] = []
        for h in save.horses where h.wild {
            let ranchPoint = CGPoint(
                x: h.homeX ?? Double(WorldPlace.wildMeadow.point.x),
                y: h.homeY ?? Double(WorldPlace.wildMeadow.point.y)
            )
            let p = WorldMapLayout3D.mapPoint(fromRanch: ranchPoint)
            let node = wildHorseMarker(at: p)
            node.name = "wild.\(h.id)"
            root.addChildNode(node)
            wilds.append(node)
        }
        let player = playerMarker(at: WorldMapLayout3D.position(of: playerAt))
        root.addChildNode(player)
        return Built(root: root, hubMarkers: markers, wildMarkers: wilds, playerMarker: player, densify: densify)
    }

    // MARK: - Terrain + water

    private static func terrainNode() -> SCNNode {
        let half = WorldMapLayout3D.terrainHalf
        let step: Float = 25
        let n = Int((2 * half) / step) + 1
        var heights = [Float](repeating: 0, count: n * n)
        for r in 0..<n {
            let z = -half + Float(r) * step
            for c in 0..<n {
                heights[r * n + c] = ground(-half + Float(c) * step, z)
            }
        }
        func h(_ r: Int, _ c: Int) -> Float { heights[min(n - 1, max(0, r)) * n + min(n - 1, max(0, c))] }
        var mesh = WorldMapMesh3D()
        mesh.grid(rows: n, cols: n, position: { r, c in
            V3(-half + Float(c) * step, h(r, c), -half + Float(r) * step)
        }, normal: { r, c in
            V3(h(r, c - 1) - h(r, c + 1), 2 * step, h(r - 1, c) - h(r + 1, c))
        }, color: { r, c in
            let x = -half + Float(c) * step, z = -half + Float(r) * step
            return WorldMapMesh3D.rgba(WorldMapTerrain.color(x, z, height: h(r, c)))
        })
        return mesh.makeNode(name: "worldmapTerrain")
    }

    private static func waterNode() -> SCNNode {
        let plane = SCNPlane(width: 16000, height: 16000)
        let m = Materials3D.satin(UIColor(red: 0.16, green: 0.60, blue: 0.74, alpha: 1), roughness: 0.12, metalness: 0.25)
        m.transparency = 0.62
        m.isDoubleSided = true
        plane.materials = [m]
        let node = SCNNode(geometry: plane)
        node.name = "worldmapWater"
        node.eulerAngles = SCNVector3(-Float.pi / 2, 0, 0)
        node.position = SCNVector3(0, -0.2, 0)
        node.renderingOrder = 10
        return node
    }

    // MARK: - Roads + fields

    static let roads: [[V2]] = [
        [V2(30, 0), V2(54, 12)],
        [V2(182, 12), V2(420, -20), V2(700, -36)],
        [V2(118, -52), V2(500, -300), V2(920, -640)],
        [V2(0, -60), V2(-40, -400), V2(-80, -700), V2(-60, -1000), V2(-20, -1500), V2(0, -1800), V2(40, -2170)],
        [V2(0, 60), V2(-100, 300), V2(-170, 495), V2(-215, 620), V2(-140, 720), V2(-120, 800)],
        [V2(118, 76), V2(500, 400), V2(980, 740), V2(1500, 1300), V2(2100, 1900), V2(2400, 2200)],
        [V2(920, -640), V2(1500, -1300), V2(2100, -1950), V2(2450, -2250), V2(2650, -2420)],
        [V2(-60, 0), V2(-300, 500), V2(-380, 900), V2(-420, 1080)],
        [V2(-160, 840), V2(-900, 1650), V2(-1600, 1850)],
        [V2(182, 12), V2(1600, 100), V2(2600, -300), V2(3600, -500), V2(4400, -560)],
    ]

    /// Sinuous, terrain-draped polyline samples every ~25 m.
    static func roadSamples(_ way: [V2]) -> [V2] {
        var out: [V2] = []
        for k in 0..<(way.count - 1) {
            let a = way[k], b = way[k + 1]
            let len = simd_length(b - a)
            let steps = max(2, Int(len / 25))
            let dir = (b - a) / max(len, 0.001)
            let perp = V2(-dir.y, dir.x)
            let wiggle = min(28, len * 0.05)
            for s in 0..<steps {
                let t = Float(s) / Float(steps)
                let bend: Float = wiggle * sin(t * Float.pi * 2)
                out.append(a + (b - a) * t + perp * bend)
            }
        }
        if let last = way.last { out.append(last) }
        return out
    }

    private static func distanceToRoads(_ p: V2) -> Float {
        var best = Float.greatestFiniteMagnitude
        for way in roads {
            for k in 0..<(way.count - 1) {
                let a = way[k], b = way[k + 1]
                let ab = b - a
                let t = WorldMapTerrain.clamp(simd_dot(p - a, ab) / max(simd_dot(ab, ab), 0.001), 0, 1)
                best = min(best, simd_length(p - (a + ab * t)))
            }
        }
        return best
    }

    private static func roadsNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let dirt = C4(0.74, 0.62, 0.44, 1)
        for way in roads {
            mesh.ribbon(points: roadSamples(way), width: 10, color: dirt, lift: 0.6, heightAt: ground)
        }
        return mesh.makeNode(name: "worldmapRoads")
    }

    private static let farmCenters: [(center: V2, barn: C4, seed: UInt64)] = [
        (V2(0, 0), C4(0.72, 0.22, 0.16, 1), 1),
        (V2(-80, -720), C4(0.92, 0.90, 0.84, 1), 2),
        (V2(920, -640), C4(0.48, 0.50, 0.54, 1), 3),
        (V2(-120, 820), C4(0.62, 0.20, 0.18, 1), 4),
        (V2(980, 760), C4(0.32, 0.46, 0.30, 1), 5),
    ]

    private static func fieldsNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let crops: [C4] = [
            C4(0.86, 0.74, 0.30, 1), C4(0.52, 0.68, 0.26, 1), C4(0.68, 0.70, 0.30, 1),
            C4(0.62, 0.48, 0.32, 1), C4(0.78, 0.80, 0.36, 1),
        ]
        for farm in farmCenters {
            var rng = WorldMapRNG(seed: farm.seed * 7919)
            for _ in 0..<9 {
                let a = rng.range(0, 2 * .pi)
                let d = rng.range(110, 260)
                let c = farm.center + V2(cos(a), sin(a)) * d
                if WorldMapTerrain.waterSigned(c.x, c.y) < 60 || distanceToRoads(c) < 30 { continue }
                if simd_length(c - WorldMapLayout3D.townCenter) < 120 { continue }
                let size = V2(rng.range(50, 110), rng.range(40, 90))
                let color = crops[Int(rng.next() * Float(crops.count)) % crops.count]
                mesh.patch(center: c, size: size, yaw: rng.range(-0.35, 0.35), color: color, lift: 0.4, heightAt: ground)
            }
        }
        return mesh.makeNode(name: "worldmapFields")
    }

    // MARK: - Forests

    private static let clearings: [(p: V2, r: Float)] = [
        (V2(0, 0), 80), (WorldMapLayout3D.townCenter, 90), (V2(736, -36), 50), (V2(-160, 580), 100),
        (V2(-80, -720), 75), (V2(920, -640), 75), (V2(-120, 820), 75), (V2(980, 760), 75),
        (V2(2100, -1950), 60), (V2(40, -2200), 60), (V2(-420, 1100), 70), (V2(1150, 1250), 120),
    ]

    private static func isClear(_ p: V2, roadMargin: Float = 18) -> Bool {
        if WorldMapTerrain.waterSigned(p.x, p.y) < 14 { return false }
        if WorldMapTerrain.cityMask(p.x, p.y) > 0.01 { return false }
        if WorldMapTerrain.desertMask(p.x, p.y) > 0.15 { return false }
        for c in clearings where simd_length(p - c.p) < c.r { return false }
        return distanceToRoads(p) > roadMargin
    }

    private enum TreeKind { case broadleaf, darkPine, pine, snowPine }

    private static func addTree(_ kind: TreeKind, at p: V2, rng: inout WorldMapRNG,
                                broad: inout WorldMapMesh3D, conifer: inout WorldMapMesh3D) {
        let y = ground(p.x, p.y)
        switch kind {
        case .broadleaf:
            let olive: [C4] = [
                C4(0.52, 0.64, 0.26, 1), C4(0.60, 0.70, 0.30, 1), C4(0.45, 0.58, 0.24, 1), C4(0.68, 0.68, 0.28, 1),
            ]
            let autumn: [C4] = [C4(0.86, 0.52, 0.18, 1), C4(0.90, 0.72, 0.22, 1)]
            let canopy = rng.next() < 0.08
                ? autumn[Int(rng.next() * 2) % 2]
                : olive[Int(rng.next() * 4) % 4]
            let cr = rng.range(4, 7)
            let trunkH = rng.range(3, 5)
            broad.cylinder(base: V3(p.x, y, p.y), radius: 0.6, height: trunkH, color: C4(0.40, 0.30, 0.20, 1), segments: 5)
            broad.ellipsoid(center: V3(p.x, y + trunkH + cr * 0.8, p.y), radii: V3(cr, cr * 1.1, cr), color: canopy, segments: 6, rings: 4)
        case .darkPine:
            let shade = rng.range(0, 0.04)
            conifer.cone(base: V3(p.x, y + 1.5, p.y), radius: rng.range(3.2, 4.2), height: rng.range(18, 26),
                         color: C4(0.07 + shade, 0.14 + shade, 0.09 + shade, 1), segments: 6)
        case .pine:
            let shade = rng.range(0, 0.05)
            conifer.cone(base: V3(p.x, y + 1.2, p.y), radius: rng.range(3.5, 5), height: rng.range(14, 20),
                         color: C4(0.14 + shade, 0.32 + shade, 0.18 + shade, 1), segments: 6)
        case .snowPine:
            conifer.cone(base: V3(p.x, y + 1.2, p.y), radius: rng.range(3, 4.5), height: rng.range(12, 18),
                         color: C4(0.16, 0.30, 0.22, 1), segments: 6, tipColor: C4(0.95, 0.96, 0.98, 1))
        }
    }

    private static func forestNodes() -> [SCNNode] {
        var broad = WorldMapMesh3D()
        var conifer = WorldMapMesh3D()
        var rng = WorldMapRNG(seed: 42)

        func fill(center: V2, radius: Float, spacing: Float, accept: (V2) -> Bool, kind: (inout WorldMapRNG) -> TreeKind) {
            var z = center.y - radius
            while z <= center.y + radius {
                var x = center.x - radius
                while x <= center.x + radius {
                    let p = V2(x + rng.range(-0.45, 0.45) * spacing, z + rng.range(-0.45, 0.45) * spacing)
                    if simd_length(p - center) <= radius, accept(p), isClear(p) {
                        let k = kind(&rng)
                        addTree(k, at: p, rng: &rng, broad: &broad, conifer: &conifer)
                    }
                    x += spacing
                }
                z += spacing
            }
        }

        // Normal forest NW — bright olive rounded canopy with open glades.
        fill(center: V2(-180, -1280), radius: 360, spacing: 13, accept: { p in
            WorldMapTerrain.forestMask(p.x, p.y) > 0.3 && WorldMapTerrain.fbm(p.x / 90, p.y / 90) > 0.32
        }, kind: { r in r.next() < 0.12 ? .pine : .broadleaf })

        // Dark forest NE — near-black dense pine spires.
        fill(center: V2(1180, -980), radius: 320, spacing: 8.5, accept: { p in
            WorldMapTerrain.darkForestMask(p.x, p.y) > 0.3
        }, kind: { _ in .darkPine })

        // Forest cover between farms / town / paths (not wall-to-wall).
        var groveRng = WorldMapRNG(seed: 7)
        var groves = 0
        while groves < 34 {
            let c = V2(groveRng.range(-1700, 1700), groveRng.range(-1600, 1600))
            if !isClear(c, roadMargin: 40) { continue }
            groves += 1
            fill(center: c, radius: groveRng.range(50, 130), spacing: 16, accept: { _ in true },
                 kind: { r in r.next() < 0.3 ? .pine : .broadleaf })
        }

        // Conifer belts toward the map margins and the north range.
        let half = WorldMapLayout3D.worldHalf
        fill(center: V2(0, 0), radius: half * 1.42, spacing: 45, accept: { p in
            let edge = max(abs(p.x), abs(p.y))
            guard edge > 1500, edge < half + 500 else { return false }
            if WorldMapTerrain.tundraMask(p.x, p.y) > 0.5 { return false }
            if ground(p.x, p.y) > 300 { return false }
            return WorldMapTerrain.fbm(p.x / 700 + 3.1, p.y / 700 - 1.7) > 0.56
        }, kind: { _ in .pine })

        // Sparse snowy pines on the tundra fringe.
        fill(center: V2(2500, 2300), radius: 1000, spacing: 40, accept: { p in
            let t = WorldMapTerrain.tundraMask(p.x, p.y)
            return t > 0.15 && t < 0.8 && ground(p.x, p.y) < 220 && WorldMapTerrain.fbm(p.x / 160, p.y / 160) > 0.5
        }, kind: { _ in .snowPine })

        return [broad.makeNode(name: "worldmapBroadleaf"), conifer.makeNode(name: "worldmapConifers")]
    }

    // MARK: - Farms

    private static func building(_ mesh: inout WorldMapMesh3D, at p: V2, size: V3, yaw: Float, wall: C4, roof: C4, roofH: Float) {
        let y = ground(p.x, p.y)
        mesh.box(base: V3(p.x, y, p.y), size: size, yaw: yaw, color: wall)
        mesh.roof(base: V3(p.x, y + size.y, p.y), width: size.x, depth: size.z, height: roofH, yaw: yaw, color: roof)
    }

    private static func fenceLoop(_ mesh: inout WorldMapMesh3D, _ pts: [V2], color: C4 = C4(0.95, 0.94, 0.90, 1), width: Float = 0.7) {
        var loop = pts
        if let first = pts.first { loop.append(first) }
        var dense: [V2] = []
        for k in 0..<(loop.count - 1) {
            let a = loop[k], b = loop[k + 1]
            let steps = max(1, Int(simd_length(b - a) / 6))
            for s in 0..<steps { dense.append(a + (b - a) * (Float(s) / Float(steps))) }
        }
        if let last = loop.last { dense.append(last) }
        mesh.ribbon(points: dense, width: width, color: color, lift: 1.1, heightAt: ground)
    }

    private static func rect(_ c: V2, _ w: Float, _ d: Float) -> [V2] {
        [V2(c.x - w / 2, c.y - d / 2), V2(c.x + w / 2, c.y - d / 2), V2(c.x + w / 2, c.y + d / 2), V2(c.x - w / 2, c.y + d / 2)]
    }

    static func ellipse(_ c: V2, _ rx: Float, _ rz: Float, segments: Int = 48) -> [V2] {
        (0..<segments).map { k in
            let a = Float(k) / Float(segments) * 2 * .pi
            return V2(c.x + cos(a) * rx, c.y + sin(a) * rz)
        }
    }

    private static func ranchAndFarmsNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let roofGrey = C4(0.34, 0.32, 0.30, 1)
        let cream = C4(0.95, 0.92, 0.86, 1)
        for farm in farmCenters {
            let c = farm.center
            let home = farm.seed == 1
            let barnP = home ? WorldMapLayout3D.position(of: .barn) : c + V2(0, -8)
            let houseP = home ? WorldMapLayout3D.position(of: .house) : c + V2(-38, -22)
            building(&mesh, at: barnP, size: V3(24, 9, 30), yaw: 0, wall: farm.barn, roof: roofGrey, roofH: 7)
            building(&mesh, at: houseP, size: V3(12, 6, 10), yaw: 0, wall: cream, roof: C4(0.46, 0.30, 0.22, 1), roofH: 4)
            let silo = c + V2(16, -24)
            mesh.cylinder(base: V3(silo.x, ground(silo.x, silo.y), silo.y), radius: 3, height: 14,
                          color: C4(0.80, 0.80, 0.78, 1), segments: 10, topColor: C4(0.50, 0.52, 0.56, 1))
            fenceLoop(&mesh, rect(c + V2(-28, 9.5), 24, 15))
            fenceLoop(&mesh, rect(c, 110, 110), color: C4(0.62, 0.48, 0.32, 1), width: 0.6)
            let arena = c + V2(0, 30)
            mesh.disc(center: arena, radius: 15, color: C4(0.86, 0.76, 0.56, 1), lift: 0.5, heightAt: ground)
            fenceLoop(&mesh, ellipse(arena, 15, 15, segments: 24))
            fenceLoop(&mesh, ellipse(c + V2(20, -6), 8, 8, segments: 16), color: C4(0.62, 0.48, 0.32, 1))
        }
        // Home ranch hubs: plots, well, lawn, orchard, wash rack yard.
        let plots = WorldMapLayout3D.position(of: .gardenPlots)
        for k in 0..<3 {
            mesh.patch(center: plots + V2(0, Float(k) * 5 - 5), size: V2(12, 3.5), yaw: 0,
                       color: C4(0.50, 0.36, 0.24, 1), lift: 0.5, heightAt: ground)
        }
        let well = WorldMapLayout3D.position(of: .well)
        mesh.cylinder(base: V3(well.x, ground(well.x, well.y), well.y), radius: 1.4, height: 1.2,
                      color: C4(0.62, 0.60, 0.58, 1), segments: 10, topColor: C4(0.26, 0.56, 0.80, 1))
        let lawn = WorldMapLayout3D.position(of: .lawn)
        mesh.patch(center: lawn, size: V2(18, 12), yaw: 0, color: C4(0.56, 0.80, 0.34, 1), lift: 0.35, heightAt: ground)
        let orchard = WorldMapLayout3D.position(of: .orchard)
        for i in 0..<4 {
            for j in 0..<3 {
                let p = orchard + V2(Float(i) * 6 - 9, Float(j) * 6 - 6)
                let y = ground(p.x, p.y)
                mesh.cylinder(base: V3(p.x, y, p.y), radius: 0.3, height: 1.8, color: C4(0.40, 0.30, 0.20, 1), segments: 5)
                mesh.ellipsoid(center: V3(p.x, y + 3, p.y), radii: V3(2, 1.8, 2), color: C4(0.40, 0.62, 0.26, 1), segments: 6, rings: 4)
            }
        }
        let wash = WorldMapLayout3D.position(of: .washRack)
        mesh.patch(center: wash, size: V2(5, 3.4), yaw: 0, color: C4(0.75, 0.77, 0.78, 1), lift: 9.2, heightAt: ground)
        return mesh.makeNode(name: "worldmapFarms")
    }

    // MARK: - Town hub (walled, fountain plaza; r64 — never enlarged)

    private static func townNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let c = WorldMapLayout3D.townCenter
        let r = WorldMapLayout3D.townRadius
        let stone = C4(0.66, 0.62, 0.56, 1)
        let stoneTop = C4(0.52, 0.50, 0.48, 1)
        let segments = 48
        for k in 0..<segments {
            let a = (Float(k) + 0.5) / Float(segments) * 2 * .pi
            let deg = a * 180 / .pi
            let nearGate = [0, 90, 180, 270, 360].contains { abs(deg - Float($0)) < 6 }
            if nearGate { continue }
            let p = c + V2(cos(a), sin(a)) * r
            let segLength: Float = 2 * Float.pi * r / Float(segments) + 0.4
            mesh.box(base: V3(p.x, ground(p.x, p.y), p.y), size: V3(3, 8, segLength),
                     yaw: a, color: stone, topColor: stoneTop)
        }
        for k in 0..<8 {
            let a = (Float(k) * 45 + 22.5) * .pi / 180
            let p = c + V2(cos(a), sin(a)) * r
            let y = ground(p.x, p.y)
            mesh.cylinder(base: V3(p.x, y, p.y), radius: 4, height: 13, color: stone, segments: 10)
            mesh.cone(base: V3(p.x, y + 13, p.y), radius: 4.8, height: 6, color: C4(0.40, 0.26, 0.20, 1), segments: 10)
        }
        mesh.disc(center: c, radius: 14, color: C4(0.70, 0.68, 0.64, 1), lift: 0.6, heightAt: ground)
        let fy = ground(c.x, c.y)
        mesh.cylinder(base: V3(c.x, fy, c.y), radius: 4.5, height: 1.2, color: stone, segments: 16,
                      topColor: C4(0.22, 0.62, 0.86, 1))
        mesh.cylinder(base: V3(c.x, fy, c.y), radius: 0.6, height: 3.2, color: C4(0.80, 0.78, 0.74, 1), segments: 8)
        for deg in [0, 90, 180, 270] {
            let a = Float(deg) * .pi / 180
            mesh.ribbon(points: [c + V2(cos(a), sin(a)) * 14, c + V2(cos(a), sin(a)) * (r + 4)], width: 6,
                        color: C4(0.70, 0.68, 0.64, 1), lift: 0.55, heightAt: ground)
        }
        let walls: [C4] = [C4(0.94, 0.90, 0.82, 1), C4(0.86, 0.78, 0.64, 1), C4(0.90, 0.86, 0.78, 1)]
        let roofs: [C4] = [C4(0.66, 0.30, 0.20, 1), C4(0.46, 0.30, 0.22, 1), C4(0.38, 0.40, 0.44, 1)]
        let shopSpots = WorldPlace.allCases.filter(\.isShop).map { WorldMapLayout3D.position(of: $0) }
        var rng = WorldMapRNG(seed: 64)
        for (ringR, count) in [(20, 8), (29, 14), (47, 22), (56, 28)] as [(Float, Int)] {
            for k in 0..<count {
                let a = (Float(k) + rng.range(-0.2, 0.2)) / Float(count) * 2 * .pi
                let deg = a * 180 / .pi
                if [0, 90, 180, 270, 360].contains(where: { abs(deg - Float($0)) < 9 }) { continue }
                let p = c + V2(cos(a), sin(a)) * ringR
                if shopSpots.contains(where: { simd_length($0 - p) < 9 }) { continue }
                let size = V3(rng.range(5.5, 8), rng.range(5, 8), rng.range(6, 9))
                building(&mesh, at: p, size: size, yaw: a, wall: walls[k % walls.count],
                         roof: roofs[Int(rng.next() * 3) % 3], roofH: rng.range(3, 4.5))
            }
        }
        let awnings: [C4] = [
            C4(0.88, 0.34, 0.42, 1), C4(0.52, 0.36, 0.22, 1), C4(0.66, 0.42, 0.78, 1), C4(0.30, 0.46, 0.70, 1),
            C4(0.40, 0.66, 0.32, 1), C4(0.86, 0.62, 0.26, 1), C4(0.24, 0.60, 0.60, 1),
        ]
        for (i, p) in shopSpots.enumerated() {
            let a = atan2(p.y - c.y, p.x - c.x)
            building(&mesh, at: p, size: V3(10, 7, 8), yaw: a, wall: C4(0.96, 0.92, 0.84, 1),
                     roof: awnings[i % awnings.count], roofH: 4)
        }
        return mesh.makeNode(name: "worldmapTown")
    }

    // MARK: - Venues (one jump, one dressage, one barrel, one racetrack — all under town scale)

    private static func venuesNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let white = C4(0.96, 0.96, 0.94, 1)
        let jump = WorldMapLayout3D.position(of: .jumpArena)
        mesh.disc(center: jump, radius: 13, color: C4(0.56, 0.78, 0.36, 1), lift: 0.5, heightAt: ground)
        fenceLoop(&mesh, ellipse(jump, 13, 13, segments: 28))
        for k in 0..<5 {
            let a = Float(k) / 5 * 2 * .pi
            let p = jump + V2(cos(a), sin(a)) * 7
            mesh.box(base: V3(p.x, ground(p.x, p.y) + 0.4, p.y), size: V3(4, 1.2, 0.4), yaw: -a + .pi / 2,
                     color: k % 2 == 0 ? white : C4(0.86, 0.26, 0.22, 1))
        }
        let dressage = WorldMapLayout3D.position(of: .dressageArena)
        mesh.patch(center: dressage + V2(0, -6), size: V2(20, 60), yaw: 0, color: C4(0.90, 0.82, 0.64, 1), lift: 0.5, heightAt: ground)
        fenceLoop(&mesh, rect(dressage + V2(0, -6), 20, 60))
        let barrel = WorldMapLayout3D.position(of: .barrelArena)
        mesh.patch(center: barrel, size: V2(34, 22), yaw: 0, color: C4(0.86, 0.74, 0.54, 1), lift: 0.5, heightAt: ground)
        fenceLoop(&mesh, rect(barrel, 34, 22))
        for (k, o) in [V2(-8, 4), V2(8, 4), V2(0, -6)].enumerated() {
            let p = barrel + o
            mesh.cylinder(base: V3(p.x, ground(p.x, p.y) + 0.4, p.y), radius: 0.7, height: 1.1,
                          color: k == 2 ? C4(0.86, 0.26, 0.22, 1) : C4(0.24, 0.42, 0.72, 1), segments: 8)
        }
        // Grass racetrack (not sand) — smaller than the town hub.
        let track = WorldMapLayout3D.racetrack
        var lane = ellipse(track.center, track.rx, track.rz, segments: 64)
        lane.append(lane[0])
        mesh.ribbon(points: lane, width: 8, color: C4(0.66, 0.78, 0.38, 1), lift: 0.55, heightAt: ground)
        fenceLoop(&mesh, ellipse(track.center, track.rx + 4.5, track.rz + 4.5, segments: 64))
        fenceLoop(&mesh, ellipse(track.center, track.rx - 4.5, track.rz - 4.5, segments: 64))
        let stand = track.center + V2(0, track.rz + 12)
        mesh.box(base: V3(stand.x, ground(stand.x, stand.y), stand.y), size: V3(30, 5, 6), color: C4(0.80, 0.78, 0.74, 1),
                 topColor: C4(0.30, 0.46, 0.70, 1))
        return mesh.makeNode(name: "worldmapVenues")
    }

    // MARK: - Cave, mine, beach, tundra, bay rock

    private static func landmarksNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        var rng = WorldMapRNG(seed: 2200)
        let rock = C4(0.50, 0.50, 0.52, 1)
        // One cave — north ridge mouth (kept subtle; passage leads to the mer city).
        let cave = WorldMapAnchor.cave.center
        for _ in 0..<9 {
            let p = cave + V2(rng.range(-40, 40), rng.range(-30, 10))
            let s = rng.range(8, 18)
            mesh.ellipsoid(center: V3(p.x, ground(p.x, p.y) + s * 0.3, p.y), radii: V3(s, s * 0.7, s * 0.9), color: rock)
        }
        mesh.ellipsoid(center: V3(cave.x, ground(cave.x, cave.y) + 4, cave.y + 4), radii: V3(9, 7, 4),
                       color: C4(0.05, 0.05, 0.07, 1))
        // Gem mine headframe near the NE city.
        let mine = WorldMapAnchor.mine.center
        let my = ground(mine.x, mine.y)
        let timber = C4(0.46, 0.32, 0.20, 1)
        for o in [V2(-4, -4), V2(4, -4), V2(4, 4), V2(-4, 4)] {
            mesh.box(base: V3(mine.x + o.x, my, mine.y + o.y), size: V3(1, 22, 1), color: timber)
        }
        mesh.box(base: V3(mine.x, my + 22, mine.y), size: V3(10, 2, 10), color: timber)
        mesh.torus(center: V3(mine.x, my + 25, mine.y), ring: 3.5, pipe: 0.4, color: C4(0.30, 0.30, 0.32, 1))
        mesh.box(base: V3(mine.x + 16, my, mine.y + 6), size: V3(14, 6, 10), color: C4(0.56, 0.44, 0.32, 1))
        for _ in 0..<5 {
            let p = mine + V2(rng.range(-50, 50), rng.range(10, 50))
            let s = rng.range(10, 22)
            mesh.ellipsoid(center: V3(p.x, ground(p.x, p.y), p.y), radii: V3(s, s * 0.45, s), color: C4(0.42, 0.40, 0.38, 1))
        }
        mesh.ribbon(points: roadSamples([mine, V2(2450, -2250), V2(2600, -2400)]), width: 2.5,
                    color: C4(0.24, 0.22, 0.22, 1), lift: 0.9, heightAt: ground)
        // Rocky islet in Silver Bay with a crown of trees (overview look).
        let islet = WorldMapLayout3D.bay.center + V2(-90, 20)
        mesh.ellipsoid(center: V3(islet.x, -2, islet.y), radii: V3(40, 14, 28), color: C4(0.46, 0.46, 0.44, 1), segments: 10, rings: 5)
        for _ in 0..<8 {
            let p = islet + V2(rng.range(-22, 22), rng.range(-14, 14))
            mesh.cone(base: V3(p.x, 9, p.y), radius: 3.5, height: 12, color: C4(0.16, 0.34, 0.20, 1), segments: 6)
        }
        // Beach driftwood + umbrellas at Silver Beach.
        let beach = WorldMapLayout3D.position(of: .beach)
        for k in 0..<4 {
            let p = beach + V2(Float(k) * 9 - 14, 18)
            let y = ground(p.x, p.y)
            mesh.cylinder(base: V3(p.x, y, p.y), radius: 0.15, height: 2.6, color: C4(0.80, 0.78, 0.74, 1), segments: 4)
            mesh.cone(base: V3(p.x, y + 2.2, p.y), radius: 2.2, height: 0.9,
                      color: k % 2 == 0 ? C4(0.90, 0.36, 0.30, 1) : C4(0.96, 0.92, 0.84, 1), segments: 8)
        }
        // Frozen tundra lake.
        let ice = V2(2280, 2120)
        mesh.disc(center: ice, radius: 55, color: C4(0.78, 0.90, 0.96, 1), lift: 0.8, segments: 28, heightAt: ground)
        return mesh.makeNode(name: "worldmapLandmarks")
    }

    // MARK: - Busy city NE (no beach)

    private static func cityNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        let c = WorldMapAnchor.busyCity.center
        let radius: Float = 330
        var rng = WorldMapRNG(seed: 2800)
        let facades: [C4] = [
            C4(0.62, 0.62, 0.64, 1), C4(0.72, 0.70, 0.66, 1), C4(0.48, 0.52, 0.58, 1),
            C4(0.80, 0.78, 0.72, 1), C4(0.40, 0.56, 0.70, 1),
        ]
        let roof = C4(0.22, 0.24, 0.28, 1)
        let block: Float = 26
        var z = c.y - radius
        while z <= c.y + radius {
            var x = c.x - radius
            while x <= c.x + radius {
                let p = V2(x, z)
                let d = simd_length(p - c)
                let edge: Float = radius * (0.88 + 0.12 * WorldMapTerrain.fbm(x / 80, z / 80))
                if d < edge {
                    let core: Float = pow(max(0, 1 - d / radius), 1.6)
                    let h: Float = 12 + 110 * core * rng.range(0.5, 1) + rng.range(0, 10)
                    let w = rng.range(12, 19), dd = rng.range(12, 19)
                    mesh.box(base: V3(x, ground(x, z), z), size: V3(w, h, dd),
                             color: facades[Int(rng.next() * Float(facades.count)) % facades.count], topColor: roof)
                }
                x += block
            }
            z += block
        }
        var ring = ellipse(c, radius + 14, radius + 14, segments: 72)
        ring.append(ring[0])
        mesh.ribbon(points: ring, width: 9, color: C4(0.40, 0.40, 0.42, 1), lift: 0.6, heightAt: ground)
        return mesh.makeNode(name: "worldmapBusyCity")
    }

    // MARK: - Underwater NW mer city (cave-primary, subtle from the surface)

    private static func underwaterNode() -> SCNNode {
        var mesh = WorldMapMesh3D()
        var rng = WorldMapRNG(seed: 3000)
        let basin = WorldMapLayout3D.basin.center
        let pearl = C4(0.86, 0.92, 0.96, 1), coral = C4(0.96, 0.56, 0.48, 1), glass = C4(0.55, 0.86, 0.84, 1)
        let tones = [pearl, coral, glass]
        var placed = 0
        var tries = 0
        while placed < 46 && tries < 600 {
            tries += 1
            let p = V2(rng.range(basin.x - 360, basin.x + 30), rng.range(basin.y - 70, basin.y + 70))
            let floor = ground(p.x, p.y)
            guard floor < -3 else { continue }
            let r = min(rng.range(2, 9), (-floor - 1.5) / 1.6)
            guard r > 1 else { continue }
            mesh.ellipsoid(center: V3(p.x, floor + r * 0.6, p.y), radii: V3(r, r, r), color: tones[placed % 3])
            placed += 1
        }
        var kelp = 0
        tries = 0
        while kelp < 90 && tries < 900 {
            tries += 1
            let p = V2(rng.range(basin.x - 420, basin.x + 60), rng.range(basin.y - 110, basin.y + 110))
            let floor = ground(p.x, p.y)
            guard floor < -2.5 else { continue }
            let top = -1.2 - rng.range(0, 1.5)
            let hh = (top - floor) / 2
            mesh.ellipsoid(center: V3(p.x, floor + hh, p.y), radii: V3(0.6, hh, 0.6), color: C4(0.20, 0.46, 0.30, 1), segments: 5, rings: 3)
            kelp += 1
        }
        // Sea-cave mouth in the basin cliff — the mer city is reached mostly through the cave system.
        let mouth = basin + V2(0, -92)
        mesh.ellipsoid(center: V3(mouth.x, ground(mouth.x, mouth.y) - 2, mouth.y), radii: V3(10, 6, 5), color: C4(0.05, 0.06, 0.08, 1))
        return mesh.makeNode(name: "worldmapUnderwater")
    }

    // MARK: - Hub markers (no on-map labels; pins only)

    static func markerColor(_ place: WorldPlace) -> UIColor {
        if place.isShop { return UIColor(red: 0.96, green: 0.76, blue: 0.24, alpha: 1) }
        if place.isShow { return UIColor(red: 0.30, green: 0.56, blue: 0.92, alpha: 1) }
        if place.gatherResourceId != nil { return UIColor(red: 0.86, green: 0.52, blue: 0.24, alpha: 1) }
        if place == .townPlaza { return UIColor(red: 0.98, green: 0.97, blue: 0.94, alpha: 1) }
        return UIColor(red: 0.36, green: 0.74, blue: 0.42, alpha: 1)
    }

    private static func pinMaterial(_ color: UIColor) -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .constant
        m.diffuse.contents = color
        return m
    }

    static func hubMarker(_ place: WorldPlace, unlocked: Bool) -> SCNNode {
        let p = WorldMapLayout3D.position(of: place)
        let node = SCNNode()
        node.name = "hub.\(place.rawValue)"
        node.position = SCNVector3(p.x, ground(p.x, p.y), p.y)
        let color = unlocked ? markerColor(place) : UIColor(white: 0.62, alpha: 1)
        let stick = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.0))
        stick.geometry?.materials = [pinMaterial(UIColor(white: 0.96, alpha: 1))]
        stick.position = SCNVector3(0, 0.5, 0)
        let head = SCNNode(geometry: SCNSphere(radius: 0.22))
        head.geometry?.materials = [pinMaterial(color)]
        head.position = SCNVector3(0, 1.12, 0)
        head.name = "head"
        node.addChildNode(stick)
        node.addChildNode(head)
        return node
    }

    static func selectionRing() -> SCNNode {
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.5, pipeRadius: 0.06))
        ring.geometry?.materials = [pinMaterial(UIColor(red: 1, green: 0.95, blue: 0.70, alpha: 1))]
        ring.name = "selectionRing"
        ring.position = SCNVector3(0, 0.05, 0)
        let pulse = SCNAction.sequence([
            SCNAction.scale(to: 1.35, duration: 0.6),
            SCNAction.scale(to: 1.0, duration: 0.6),
        ])
        ring.runAction(SCNAction.repeatForever(pulse))
        return ring
    }

    private static func wildHorseMarker(at p: V2) -> SCNNode {
        let node = SCNNode()
        node.position = SCNVector3(p.x, ground(p.x, p.y), p.y)
        let body = SCNNode(geometry: SCNSphere(radius: 0.16))
        body.geometry?.materials = [pinMaterial(UIColor(red: 0.56, green: 0.38, blue: 0.24, alpha: 1))]
        body.scale = SCNVector3(1.6, 0.9, 0.9)
        body.position = SCNVector3(0, 0.25, 0)
        node.addChildNode(body)
        return node
    }

    private static func playerMarker(at p: V2) -> SCNNode {
        let node = SCNNode()
        node.name = "player"
        node.position = SCNVector3(p.x, ground(p.x, p.y), p.y)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.24, bottomRadius: 0, height: 0.5))
        tip.geometry?.materials = [pinMaterial(UIColor(red: 0.95, green: 0.36, blue: 0.30, alpha: 1))]
        tip.position = SCNVector3(0, 1.75, 0)
        node.addChildNode(tip)
        let bob = SCNAction.sequence([
            SCNAction.moveBy(x: 0, y: 0.15, z: 0, duration: 0.7),
            SCNAction.moveBy(x: 0, y: -0.15, z: 0, duration: 0.7),
        ])
        tip.runAction(SCNAction.repeatForever(bob))
        return node
    }

    // MARK: - Light, sky, haze

    static func applyLighting(_ scene: SCNScene) {
        let sun = SCNNode()
        sun.name = "worldmapSun"
        let light = SCNLight()
        light.type = .directional
        light.intensity = 850
        light.color = RanchPalette.htSunKey
        sun.light = light
        sun.eulerAngles = SCNVector3(-0.95, 0.75, 0)
        scene.rootNode.addChildNode(sun)

        let fill = SCNNode()
        fill.name = "worldmapFill"
        let ambient = SCNLight()
        ambient.type = .ambient
        ambient.intensity = 430
        ambient.color = RanchPalette.htSkyFill
        fill.light = ambient
        scene.rootNode.addChildNode(fill)

        let size = CGSize(width: 8, height: 256)
        let sky = UIGraphicsImageRenderer(size: size).image { ctx in
            let colors = [RanchPalette.skyTop.cgColor, RanchPalette.skyMid.cgColor, RanchPalette.skyHorizon.cgColor] as CFArray
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 0.55, 1]) {
                ctx.cgContext.drawLinearGradient(gradient, start: .zero, end: CGPoint(x: 0, y: size.height), options: [])
            }
        }
        scene.background.contents = sky
        scene.fogColor = RanchPalette.htHaze
        scene.fogStartDistance = 6000
        scene.fogEndDistance = 16000
    }
}
