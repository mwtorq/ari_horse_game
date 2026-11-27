import SceneKit
import UIKit

/// Full Emerald Pasture immersive world — barns, house, town, arenas, nature.
enum RanchSCNWorld {
    static func build(
        into scene: SCNScene,
        farmName: String,
        weathered: Double,
        lawnHeight: Double
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "ranch3d"
        scene.rootNode.addChildNode(root)

        scene.background.contents = RanchPalette.skyHorizon
        scene.fogStartDistance = 55
        scene.fogEndDistance = 120
        scene.fogColor = RanchPalette.skyHorizon
        scene.lightingEnvironment.contents = RanchPalette.cream
        scene.lightingEnvironment.intensity = 0.55

        addLighting(to: scene)
        addTerrain(to: root, weathered: weathered, lawnHeight: lawnHeight)
        addBarn(to: root, at: WorldCoords3D.place(.barn), weathered: weathered)
        addHouse(to: root, at: WorldCoords3D.place(.house), farmName: farmName)
        addFenceRing(to: root, center: WorldCoords3D.place(.pasture), radius: 8)
        addPond(to: root, at: WorldCoords3D.place(.well) + SCNVector3(2.5, 0, -1.5))
        addArena(to: root, at: WorldCoords3D.place(.jumpArena), color: RanchPalette.dirt)
        addArena(to: root, at: WorldCoords3D.place(.dressageArena), color: RanchPalette.sand)
        addArena(to: root, at: WorldCoords3D.place(.barrelArena), color: RanchPalette.ochre)
        addArena(to: root, at: WorldCoords3D.place(.raceTrack), color: RanchPalette.dirt, wide: true)
        addTownShops(to: root)
        addTrees(to: root)
        addHubMarkers(to: root)

        return root
    }

    static func refreshLawn(in root: SCNNode?, lawnHeight: Double) {
        guard let lawn = root?.childNode(withName: "lawnPatch", recursively: true) else { return }
        let g = lawnHeight > 0.5 ? RanchPalette.meadow : RanchPalette.sage
        lawn.geometry?.firstMaterial?.diffuse.contents = g
    }

    static func refreshDebris(in root: SCNNode?, weathered: Double) {
        guard let debris = root?.childNode(withName: "debrisGroup", recursively: true) else { return }
        debris.isHidden = weathered < 0.25
        debris.opacity = CGFloat(min(1, weathered))
    }

    private static func addLighting(to scene: SCNScene) {
        let sun = SCNNode()
        sun.light = SCNLight()
        sun.light?.type = .directional
        sun.light?.color = UIColor(red: 1.0, green: 0.96, blue: 0.88, alpha: 1)
        sun.light?.intensity = 1100
        sun.light?.castsShadow = true
        sun.light?.shadowMode = .deferred
        sun.light?.shadowSampleCount = 8
        sun.light?.shadowMapSize = CGSize(width: 2048, height: 2048)
        sun.light?.shadowColor = UIColor(white: 0, alpha: 0.35)
        sun.eulerAngles = SCNVector3(-0.85, 0.55, 0)
        scene.rootNode.addChildNode(sun)

        let fill = SCNNode()
        fill.light = SCNLight()
        fill.light?.type = .ambient
        fill.light?.color = RanchPalette.skyHorizon
        fill.light?.intensity = 350
        scene.rootNode.addChildNode(fill)

        let hemi = SCNNode()
        hemi.light = SCNLight()
        hemi.light?.type = .omni
        hemi.light?.color = RanchPalette.cream
        hemi.light?.intensity = 220
        hemi.position = SCNVector3(0, 25, 0)
        scene.rootNode.addChildNode(hemi)
    }

    private static func addTerrain(to root: SCNNode, weathered: Double, lawnHeight: Double) {
        let ground = SCNNode(geometry: SCNFloor())
        ground.geometry?.firstMaterial = Materials3D.matte(RanchPalette.meadow, roughness: 0.92)
        if let floor = ground.geometry as? SCNFloor {
            floor.reflectivity = 0
        }
        ground.position = SCNVector3(0, 0, 0)
        root.addChildNode(ground)

        // Soft hills
        for (x, z, s) in [(-18, 12, 6.0), (22, -8, 5.0), (35, 18, 7.0), (-30, -15, 5.5)] as [(Float, Float, Float)] {
            let hill = SCNNode(geometry: SCNSphere(radius: CGFloat(s)))
            hill.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sage, roughness: 0.9)
            hill.scale = SCNVector3(1.6, 0.28, 1.4)
            hill.position = SCNVector3(x, -s * 0.22, z)
            root.addChildNode(hill)
        }

        let lawn = SCNNode(geometry: SCNPlane(width: 10, height: 8))
        lawn.name = "lawnPatch"
        lawn.geometry?.firstMaterial = Materials3D.matte(lawnHeight > 0.5 ? RanchPalette.meadow : RanchPalette.sage, roughness: 0.88)
        lawn.eulerAngles.x = -.pi / 2
        lawn.position = WorldCoords3D.place(.lawn) + SCNVector3(0, 0.02, 0)
        root.addChildNode(lawn)

        let path = SCNNode(geometry: SCNBox(width: 2.2, height: 0.04, length: 28, chamferRadius: 0.02))
        path.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.85)
        let house = WorldCoords3D.place(.house)
        let barn = WorldCoords3D.place(.barn)
        path.position = SCNVector3((house.x + barn.x) / 2, 0.02, (house.z + barn.z) / 2)
        root.addChildNode(path)

        let debris = SCNNode()
        debris.name = "debrisGroup"
        for i in 0..<8 {
            let board = SCNNode(geometry: SCNBox(width: 0.8, height: 0.08, length: 0.15, chamferRadius: 0.01))
            board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            board.position = WorldCoords3D.place(.barn) + SCNVector3(Float(i % 4) * 1.2 - 2, 0.05, Float(i / 4) * 1.4 + 3)
            board.eulerAngles.y = Float(i) * 0.4
            debris.addChildNode(board)
        }
        debris.opacity = CGFloat(min(1, weathered))
        debris.isHidden = weathered < 0.25
        root.addChildNode(debris)
    }

    private static func addBarn(to root: SCNNode, at p: SCNVector3, weathered: Double) {
        let barn = SCNNode()
        barn.name = "barn"
        barn.position = p

        let body = SCNNode(geometry: SCNBox(width: 8, height: 4.2, length: 12, chamferRadius: 0.08))
        let red = weathered > 0.5
            ? UIColor(red: 0.55, green: 0.28, blue: 0.22, alpha: 1)
            : RanchPalette.terracotta
        body.geometry?.firstMaterial = Materials3D.satin(red, roughness: 0.7)
        body.position = SCNVector3(0, 2.1, 0)
        barn.addChildNode(body)

        // Peaked roof (two slopes) — reads less like a slab Minecraft barn
        let roofL = SCNNode(geometry: SCNBox(width: 5.2, height: 0.28, length: 13.2, chamferRadius: 0.03))
        roofL.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.78)
        roofL.position = SCNVector3(-2.2, 4.55, 0)
        roofL.eulerAngles.z = 0.32
        barn.addChildNode(roofL)
        let roofR = SCNNode(geometry: SCNBox(width: 5.2, height: 0.28, length: 13.2, chamferRadius: 0.03))
        roofR.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.78)
        roofR.position = SCNVector3(2.2, 4.55, 0)
        roofR.eulerAngles.z = -0.32
        barn.addChildNode(roofR)
        let ridge = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 13.4, chamferRadius: 0.04))
        ridge.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        ridge.position = SCNVector3(0, 5.15, 0)
        barn.addChildNode(ridge)

        // Open aisle + stalls feel
        let aisle = SCNNode(geometry: SCNBox(width: 2.4, height: 3.2, length: 0.2, chamferRadius: 0.02))
        aisle.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.08, alpha: 0.35), roughness: 1)
        aisle.position = SCNVector3(0, 1.6, 6.05)
        barn.addChildNode(aisle)

        for i in 0..<5 {
            let stall = SCNNode(geometry: SCNBox(width: 1.4, height: 1.2, length: 0.08, chamferRadius: 0.02))
            stall.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            stall.position = SCNVector3(Float(i) * 1.5 - 3, 0.7, 5.9)
            barn.addChildNode(stall)
        }

        let loft = SCNNode(geometry: SCNBox(width: 3.5, height: 1.4, length: 0.15, chamferRadius: 0.02))
        loft.geometry?.firstMaterial = Materials3D.wood()
        loft.position = SCNVector3(0, 3.4, 6.05)
        barn.addChildNode(loft)

        root.addChildNode(barn)
    }

    private static func addHouse(to root: SCNNode, at p: SCNVector3, farmName: String) {
        let house = SCNNode()
        house.position = p
        let body = SCNNode(geometry: SCNBox(width: 5.5, height: 3.4, length: 6.5, chamferRadius: 0.06))
        body.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
        body.position = SCNVector3(0, 1.7, 0)
        house.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 6.4, height: 0.3, length: 7.4, chamferRadius: 0.03))
        roof.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        roof.position = SCNVector3(0, 3.7, 0)
        house.addChildNode(roof)
        let porch = SCNNode(geometry: SCNBox(width: 4, height: 0.12, length: 1.8, chamferRadius: 0.02))
        porch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        porch.position = SCNVector3(0, 0.08, 3.6)
        house.addChildNode(porch)

        // Farm name billboard
        let text = SCNText(string: farmName, extrusionDepth: 0.04)
        text.font = UIFont(name: "Georgia-Bold", size: 0.35) ?? .systemFont(ofSize: 0.35, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (minB, maxB) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((minB.x + maxB.x) / 2, minB.y, 0)
        label.position = SCNVector3(0, 2.6, 3.4)
        label.scale = SCNVector3(0.9, 0.9, 0.9)
        house.addChildNode(label)

        root.addChildNode(house)
    }

    private static func addFenceRing(to root: SCNNode, center: SCNVector3, radius: Float) {
        let posts = 24
        for i in 0..<posts {
            let a0 = Float(i) / Float(posts) * (.pi * 2)
            let a1 = Float(i + 1) / Float(posts) * (.pi * 2)
            let p0 = SCNVector3(center.x + cos(a0) * radius, 0, center.z + sin(a0) * radius)
            let p1 = SCNVector3(center.x + cos(a1) * radius, 0, center.z + sin(a1) * radius)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.15))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = p0 + SCNVector3(0, 0.55, 0)
            root.addChildNode(post)
            let rail = SCNNode(geometry: SCNBox(width: CGFloat(radius * 2 * sin(.pi / Float(posts)) * 1.05), height: 0.08, length: 0.06, chamferRadius: 0.02))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.position = SCNVector3((p0.x + p1.x) / 2, 0.75, (p0.z + p1.z) / 2)
            rail.eulerAngles.y = atan2(p1.x - p0.x, p1.z - p0.z)
            root.addChildNode(rail)
        }
    }

    private static func addPond(to root: SCNNode, at p: SCNVector3) {
        let water = SCNNode(geometry: SCNCylinder(radius: 2.4, height: 0.08))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0, 0.04, 0)
        root.addChildNode(water)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 2.5, pipeRadius: 0.12))
        rim.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.85)
        rim.position = p + SCNVector3(0, 0.08, 0)
        root.addChildNode(rim)
    }

    private static func addArena(to root: SCNNode, at p: SCNVector3, color: UIColor, wide: Bool = false) {
        let w: CGFloat = wide ? 18 : 10
        let l: CGFloat = wide ? 8 : 8
        let pad = SCNNode(geometry: SCNBox(width: w, height: 0.05, length: l, chamferRadius: 0.02))
        pad.geometry?.firstMaterial = Materials3D.matte(color, roughness: 0.9)
        pad.position = p + SCNVector3(0, 0.03, 0)
        root.addChildNode(pad)
        // Rail
        for dx in [-w / 2, w / 2] {
            let rail = SCNNode(geometry: SCNBox(width: 0.1, height: 0.9, length: l, chamferRadius: 0.02))
            rail.geometry?.firstMaterial = Materials3D.wood()
            rail.position = p + SCNVector3(Float(dx), 0.45, 0)
            root.addChildNode(rail)
        }
    }

    private static func addTownShops(to root: SCNNode) {
        let shops: [(WorldPlace, UIColor)] = [
            (.maryTreats, RanchPalette.cream),
            (.garyTack, RanchPalette.woodLight),
            (.rayBoutique, RanchPalette.ochre),
            (.markEquipment, RanchPalette.stone),
            (.frankGarden, RanchPalette.sage),
            (.rosaHorses, RanchPalette.terracotta),
            (.juanBreeding, RanchPalette.ochreDeep)
        ]
        for (place, color) in shops {
            let shop = SCNNode(geometry: SCNBox(width: 3.2, height: 2.6, length: 3.6, chamferRadius: 0.05))
            shop.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.65)
            shop.position = WorldCoords3D.place(place) + SCNVector3(0, 1.3, 0)
            root.addChildNode(shop)
            let roof = SCNNode(geometry: SCNBox(width: 3.6, height: 0.2, length: 4.0, chamferRadius: 0.02))
            roof.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            roof.position = WorldCoords3D.place(place) + SCNVector3(0, 2.75, 0)
            root.addChildNode(roof)
        }
        // Plaza
        let plaza = SCNNode(geometry: SCNCylinder(radius: 6, height: 0.06))
        plaza.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        plaza.position = WorldCoords3D.place(.townPlaza) + SCNVector3(0, 0.03, 0)
        root.addChildNode(plaza)
    }

    private static func addTrees(to root: SCNNode) {
        let spots: [SCNVector3] = [
            WorldCoords3D.place(.forest) + SCNVector3(-2, 0, 1),
            WorldCoords3D.place(.forest) + SCNVector3(3, 0, -2),
            WorldCoords3D.place(.forest) + SCNVector3(1, 0, 4),
            WorldCoords3D.place(.orchard) + SCNVector3(-1, 0, 0),
            WorldCoords3D.place(.orchard) + SCNVector3(2, 0, 1),
            WorldCoords3D.place(.orchard) + SCNVector3(0, 0, -2),
            WorldCoords3D.place(.house) + SCNVector3(-4, 0, 3),
            WorldCoords3D.place(.pasture) + SCNVector3(10, 0, 4),
            WorldCoords3D.place(.wildMeadow) + SCNVector3(-3, 0, 2),
            WorldCoords3D.place(.beach) + SCNVector3(-5, 0, 2)
        ]
        for (i, p) in spots.enumerated() {
            let trunk = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 2.4))
            trunk.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            trunk.position = p + SCNVector3(0, 1.2, 0)
            root.addChildNode(trunk)
            let canopy = SCNNode(geometry: SCNSphere(radius: CGFloat(1.4 + Float(i % 3) * 0.2)))
            canopy.geometry?.firstMaterial = Materials3D.foliage(i % 2 == 0 ? RanchPalette.sage : RanchPalette.meadow)
            canopy.position = p + SCNVector3(0, 2.8, 0)
            canopy.scale = SCNVector3(1.2, 0.95, 1.15)
            root.addChildNode(canopy)
        }
        // Beach strip
        let sand = SCNNode(geometry: SCNBox(width: 14, height: 0.08, length: 6, chamferRadius: 0.02))
        sand.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sand, roughness: 0.95)
        sand.position = WorldCoords3D.place(.beach) + SCNVector3(0, 0.04, 0)
        root.addChildNode(sand)
        let surf = SCNNode(geometry: SCNBox(width: 14, height: 0.05, length: 3, chamferRadius: 0.02))
        surf.geometry?.firstMaterial = Materials3D.water()
        surf.position = WorldCoords3D.place(.beach) + SCNVector3(0, 0.03, 4)
        root.addChildNode(surf)
    }

    private static func addHubMarkers(to root: SCNNode) {
        for place in WorldPlace.allCases {
            let disc = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.04))
            disc.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent.withAlphaComponent(0.55), roughness: 0.4)
            disc.position = WorldCoords3D.place(place) + SCNVector3(0, 0.05, 0)
            disc.name = "hub-\(place.rawValue)"
            root.addChildNode(disc)
        }
    }
}

private extension SCNVector3 {
    static func + (lhs: SCNVector3, rhs: SCNVector3) -> SCNVector3 {
        SCNVector3(lhs.x + rhs.x, lhs.y + rhs.y, lhs.z + rhs.z)
    }
}
