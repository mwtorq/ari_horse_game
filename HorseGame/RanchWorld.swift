import SpriteKit

/// Expanded Emerald Pasture map with town, arenas, wild meadow (B5 hubs).
/// B9: soft painterly props, linear grass, depth shadows — no blocky shapes.
enum RanchWorld {
    static let worldSize = CGSize(width: 3800, height: 2200)

    @discardableResult
    static func build(into parent: SKNode, farmName: String, weathered: Double, lawnHeight: Double = 0.85) -> SKNode {
        let root = SKNode()
        root.name = "ranch"
        parent.addChild(root)

        let skyWash = SKSpriteNode(
            texture: PainterlySprites.skyWash(),
            size: CGSize(width: worldSize.width, height: worldSize.height * 0.55)
        )
        skyWash.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.72)
        skyWash.zPosition = -20
        root.addChild(skyWash)
        let skyBot = SKSpriteNode(color: Theme.skyBottom, size: CGSize(width: worldSize.width, height: worldSize.height * 0.42))
        skyBot.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.38)
        skyBot.zPosition = -19
        root.addChild(skyBot)

        let tile = TextureFactory.grassTile(seed: 42)
        let tileSize: CGFloat = 256
        let cols = Int(ceil(worldSize.width / tileSize))
        let rows = Int(ceil(worldSize.height * 0.7 / tileSize))
        for r in 0..<rows {
            for c in 0..<cols {
                let node = SKSpriteNode(texture: tile, size: CGSize(width: tileSize, height: tileSize))
                node.position = CGPoint(x: CGFloat(c) * tileSize + tileSize / 2, y: CGFloat(r) * tileSize + tileSize / 2)
                node.zPosition = -10
                if (r + c) % 2 == 0 {
                    node.color = Theme.grassDark
                    node.colorBlendFactor = 0.08 + 0.06 * weathered
                }
                let nearLawn = hypot(node.position.x - WorldPlace.lawn.point.x, node.position.y - WorldPlace.lawn.point.y) < 220
                if nearLawn {
                    node.name = "lawnTile"
                    node.color = lawnHeight > 0.6 ? Theme.grassDark : Theme.grassLight
                    node.colorBlendFactor = 0.12 + 0.22 * lawnHeight
                }
                root.addChild(node)
            }
        }

        // Soft roads
        addRoad(root, from: WorldPlace.house.point, to: WorldPlace.barn.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.pasture.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.townPlaza.point)
        addRoad(root, from: WorldPlace.pasture.point, to: WorldPlace.jumpArena.point)
        addRoad(root, from: WorldPlace.jumpArena.point, to: WorldPlace.raceTrack.point)

        let barn = SKSpriteNode(texture: PainterlySprites.barn(), size: CGSize(width: 236, height: 172))
        barn.position = WorldPlace.barn.point
        barn.zPosition = 5
        barn.color = SKColor(white: 0.55, alpha: 1)
        barn.colorBlendFactor = 0.22 * weathered
        root.addChild(barn)

        let sign = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        sign.text = farmName
        sign.fontSize = 15
        sign.fontColor = Theme.hudInk
        sign.position = CGPoint(x: WorldPlace.barn.point.x, y: WorldPlace.barn.point.y + 86)
        sign.zPosition = 6
        root.addChild(sign)

        let house = SKSpriteNode(texture: PainterlySprites.house(), size: CGSize(width: 162, height: 122))
        house.position = WorldPlace.house.point
        house.zPosition = 4
        root.addChild(house)

        // Weathered debris (soft painterly chips)
        if weathered > 0.15 {
            let debrisCount = Int(4 + weathered * 8)
            for i in 0..<debrisCount {
                let d = SKSpriteNode(texture: PainterlySprites.debris(seed: i), size: CGSize(width: 22 + CGFloat(i % 3) * 6, height: 14))
                let base = i % 2 == 0 ? WorldPlace.house.point : WorldPlace.barn.point
                d.position = CGPoint(
                    x: base.x + CGFloat((i * 37) % 160) - 70,
                    y: base.y - 50 - CGFloat((i * 19) % 40)
                )
                d.zRotation = CGFloat(i) * 0.4
                d.zPosition = 3
                d.alpha = 0.75 + 0.2 * weathered
                d.name = "debris"
                root.addChild(d)
            }
        }

        // Practice jumps — soft AA fence sprites
        let jumpArena = WorldPlace.jumpArena.point
        for i in 0..<3 {
            let fence = SKSpriteNode(texture: PainterlySprites.jumpFence(), size: CGSize(width: 56, height: 36))
            fence.position = CGPoint(x: jumpArena.x - 40 + CGFloat(i) * 40, y: jumpArena.y - 10 + CGFloat(i) * 8)
            fence.zPosition = 2
            root.addChild(fence)
        }
        let homeJump = CGPoint(x: WorldPlace.pasture.point.x - 80, y: WorldPlace.pasture.point.y - 40)
        for i in 0..<2 {
            let fence = SKSpriteNode(texture: PainterlySprites.jumpFence(), size: CGSize(width: 48, height: 30))
            fence.position = CGPoint(x: homeJump.x + CGFloat(i) * 36, y: homeJump.y)
            fence.zPosition = 2
            fence.name = "homeJump"
            fence.alpha = 0.9
            root.addChild(fence)
        }

        // Beach sand strip — soft rounded
        let beachTex = TextureFactory.softRect(
            color: SKColor(red: 0.90, green: 0.82, blue: 0.62, alpha: 1),
            size: CGSize(width: 280, height: 90),
            corner: 28,
            key: "beach-v4"
        )
        let beach = SKSpriteNode(texture: beachTex, size: CGSize(width: 280, height: 90))
        beach.position = WorldPlace.beach.point
        beach.zPosition = -3
        root.addChild(beach)
        let surf = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.water, size: CGSize(width: 280, height: 40), corner: 16, key: "surf-v4"),
            size: CGSize(width: 280, height: 36)
        )
        surf.position = CGPoint(x: WorldPlace.beach.point.x, y: WorldPlace.beach.point.y - 40)
        surf.zPosition = -2
        root.addChild(surf)

        // Barrel markers
        for i in 0..<3 {
            let ang = CGFloat(i) * (.pi * 2 / 3)
            let barrel = SKSpriteNode(texture: PainterlySprites.barrel(), size: CGSize(width: 24, height: 28))
            barrel.position = CGPoint(
                x: WorldPlace.barrelArena.point.x + cos(ang) * 45,
                y: WorldPlace.barrelArena.point.y + sin(ang) * 30
            )
            barrel.zPosition = 2
            root.addChild(barrel)
        }

        // Pond / wash
        let pond = SKSpriteNode(
            texture: TextureFactory.circle(color: Theme.water, diameter: 160, key: "wash-pond-v4"),
            size: CGSize(width: 120, height: 70)
        )
        pond.position = WorldPlace.washRack.point
        pond.zPosition = -2
        root.addChild(pond)

        let wellRing = SKSpriteNode(
            texture: TextureFactory.circle(color: Theme.water.withAlphaComponent(0.55), diameter: 56, key: "well-v4"),
            size: CGSize(width: 44, height: 44)
        )
        wellRing.position = WorldPlace.well.point
        wellRing.zPosition = 1
        root.addChild(wellRing)
        let wellRim = SKShapeNode(circleOfRadius: 22)
        wellRim.strokeColor = Theme.fence
        wellRim.lineWidth = 3
        wellRim.fillColor = .clear
        wellRim.position = WorldPlace.well.point
        wellRim.zPosition = 2
        root.addChild(wellRim)

        // Town ring shops (painterly fronts)
        for place in WorldPlace.allCases where place.isShop || place == .townPlaza {
            let b = SKSpriteNode(
                texture: PainterlySprites.shopFront(seed: place.rawValue),
                size: CGSize(width: 96, height: 72)
            )
            b.position = place.point
            b.zPosition = 3
            root.addChild(b)
        }

        // Arenas — soft textured rings
        for place in [WorldPlace.jumpArena, .dressageArena, .barrelArena, .raceTrack] {
            let ring = SKSpriteNode(texture: PainterlySprites.arenaRing(), size: CGSize(width: 170, height: 108))
            ring.position = place.point
            ring.zPosition = -1
            root.addChild(ring)
        }

        // Trees + orchard (painterly)
        let treeSpots = [
            CGPoint(x: 300, y: 700), CGPoint(x: 1700, y: 1300), CGPoint(x: 3100, y: 900),
            CGPoint(x: 3500, y: 1500), CGPoint(x: 900, y: 400), WorldPlace.forest.point
        ]
        for (i, p) in treeSpots.enumerated() {
            let c = SKSpriteNode(texture: PainterlySprites.tree(seed: i), size: CGSize(width: 86, height: 106))
            c.position = p
            c.zPosition = 2
            root.addChild(c)
        }
        for i in 0..<4 {
            let apple = SKSpriteNode(texture: PainterlySprites.tree(seed: 10 + i), size: CGSize(width: 66, height: 80))
            apple.position = CGPoint(
                x: WorldPlace.orchard.point.x + CGFloat(i % 2) * 50 - 25,
                y: WorldPlace.orchard.point.y + CGFloat(i / 2) * 40 - 20
            )
            apple.zPosition = 2
            root.addChild(apple)
        }

        // Garden plot beds — soft rounded dirt
        let gp = WorldPlace.gardenPlots.point
        let bedTex = TextureFactory.softRect(
            color: SKColor(red: 0.44, green: 0.34, blue: 0.24, alpha: 1),
            size: CGSize(width: 32, height: 22),
            corner: 5,
            key: "garden-bed-v4"
        )
        for i in 0..<8 {
            let bed = SKSpriteNode(texture: bedTex, size: CGSize(width: 28, height: 18))
            bed.position = CGPoint(x: gp.x + CGFloat(i % 4) * 36 - 54, y: gp.y + CGFloat(i / 4) * 28 - 14)
            bed.zPosition = 1
            root.addChild(bed)
        }

        return root
    }

    static func refreshLawnTint(in parent: SKNode, lawnHeight: Double) {
        parent.enumerateChildNodes(withName: "//lawnTile") { node, _ in
            guard let sprite = node as? SKSpriteNode else { return }
            sprite.color = lawnHeight > 0.6 ? Theme.grassDark : Theme.grassLight
            sprite.colorBlendFactor = 0.12 + 0.22 * lawnHeight
        }
    }

    static func refreshDebris(in parent: SKNode, weathered: Double) {
        if weathered < 0.2 {
            parent.enumerateChildNodes(withName: "//debris") { node, _ in
                node.run(.sequence([.fadeOut(withDuration: 0.35), .removeFromParent()]))
            }
        }
    }

    private static func addRoad(_ root: SKNode, from: CGPoint, to: CGPoint) {
        let dx = to.x - from.x
        let dy = to.y - from.y
        let len = hypot(dx, dy)
        let road = SKSpriteNode(texture: TextureFactory.softPath(length: 128, width: 36), size: CGSize(width: len, height: 30))
        road.position = CGPoint(x: (from.x + to.x) / 2, y: (from.y + to.y) / 2)
        road.zRotation = atan2(dy, dx)
        road.zPosition = -6
        road.alpha = 0.9
        root.addChild(road)
    }
}
