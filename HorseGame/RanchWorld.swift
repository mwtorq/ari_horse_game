import SpriteKit

/// Expanded Emerald Pasture map with town, arenas, wild meadow (B5 hubs).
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
                    node.colorBlendFactor = 0.1 + 0.08 * weathered
                }
                // Taller lawn = greener / darker near house lawn hub
                let nearLawn = hypot(node.position.x - WorldPlace.lawn.point.x, node.position.y - WorldPlace.lawn.point.y) < 220
                if nearLawn {
                    node.name = "lawnTile"
                    node.color = lawnHeight > 0.6 ? Theme.grassDark : Theme.grassLight
                    node.colorBlendFactor = 0.15 + 0.25 * lawnHeight
                }
                root.addChild(node)
            }
        }

        // Roads
        addRoad(root, from: WorldPlace.house.point, to: WorldPlace.barn.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.pasture.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.townPlaza.point)
        addRoad(root, from: WorldPlace.pasture.point, to: WorldPlace.jumpArena.point)
        addRoad(root, from: WorldPlace.jumpArena.point, to: WorldPlace.raceTrack.point)

        let barnTex = PainterlySprites.barn()
        let barn = SKSpriteNode(texture: barnTex, size: CGSize(width: 220, height: 160))
        barn.position = WorldPlace.barn.point
        barn.zPosition = 5
        // Weathered tint
        barn.color = SKColor(white: 0.55, alpha: 1)
        barn.colorBlendFactor = 0.25 * weathered
        root.addChild(barn)

        let sign = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        sign.text = farmName
        sign.fontSize = 15
        sign.fontColor = Theme.hudInk
        sign.position = CGPoint(x: WorldPlace.barn.point.x, y: WorldPlace.barn.point.y + 78)
        sign.zPosition = 6
        root.addChild(sign)

        // House block (painterly)
        let house = SKSpriteNode(texture: PainterlySprites.house(), size: CGSize(width: 150, height: 112))
        house.position = WorldPlace.house.point
        house.zPosition = 4
        root.addChild(house)

        // Weathered debris / overgrowth near house & barn (P20)
        if weathered > 0.15 {
            let debrisCount = Int(4 + weathered * 8)
            for i in 0..<debrisCount {
                let d = SKShapeNode(rectOf: CGSize(width: 18 + CGFloat(i % 3) * 6, height: 10), cornerRadius: 3)
                d.fillColor = SKColor(red: 0.45, green: 0.38, blue: 0.28, alpha: 0.55 + 0.2 * weathered)
                d.strokeColor = .clear
                let base = i % 2 == 0 ? WorldPlace.house.point : WorldPlace.barn.point
                d.position = CGPoint(
                    x: base.x + CGFloat((i * 37) % 160) - 70,
                    y: base.y - 50 - CGFloat((i * 19) % 40)
                )
                d.zRotation = CGFloat(i) * 0.4
                d.zPosition = 3
                d.name = "debris"
                root.addChild(d)
            }
        }

        // Practice jumps in jump arena (extra rails if upgrade owned — always show base 3)
        let jumpArena = WorldPlace.jumpArena.point
        let jumpCount = 3
        for i in 0..<jumpCount {
            let rail = SKShapeNode(rectOf: CGSize(width: 48, height: 6), cornerRadius: 2)
            rail.fillColor = Theme.fence
            rail.strokeColor = .clear
            rail.position = CGPoint(x: jumpArena.x - 40 + CGFloat(i) * 40, y: jumpArena.y - 10 + CGFloat(i) * 8)
            rail.zPosition = 2
            root.addChild(rail)
            let postL = SKShapeNode(rectOf: CGSize(width: 5, height: 28), cornerRadius: 1)
            postL.fillColor = Theme.barnTrim
            postL.strokeColor = .clear
            postL.position = CGPoint(x: rail.position.x - 22, y: rail.position.y - 8)
            postL.zPosition = 2
            root.addChild(postL)
            let postR = postL.copy() as! SKShapeNode
            postR.position = CGPoint(x: rail.position.x + 22, y: rail.position.y - 8)
            root.addChild(postR)
        }
        // Home practice set near pasture
        let homeJump = CGPoint(x: WorldPlace.pasture.point.x - 80, y: WorldPlace.pasture.point.y - 40)
        for i in 0..<2 {
            let rail = SKShapeNode(rectOf: CGSize(width: 40, height: 5), cornerRadius: 2)
            rail.fillColor = Theme.fence.withAlphaComponent(0.85)
            rail.strokeColor = .clear
            rail.position = CGPoint(x: homeJump.x + CGFloat(i) * 36, y: homeJump.y)
            rail.zPosition = 2
            rail.name = "homeJump"
            root.addChild(rail)
        }

        // Beach sand strip
        let beach = SKShapeNode(rectOf: CGSize(width: 280, height: 90), cornerRadius: 20)
        beach.fillColor = SKColor(red: 0.90, green: 0.82, blue: 0.62, alpha: 0.9)
        beach.strokeColor = .clear
        beach.position = WorldPlace.beach.point
        beach.zPosition = -3
        root.addChild(beach)
        let surf = SKShapeNode(rectOf: CGSize(width: 280, height: 36), cornerRadius: 12)
        surf.fillColor = Theme.water
        surf.strokeColor = .clear
        surf.position = CGPoint(x: WorldPlace.beach.point.x, y: WorldPlace.beach.point.y - 40)
        surf.zPosition = -2
        root.addChild(surf)

        // Barrel markers
        for i in 0..<3 {
            let ang = CGFloat(i) * (.pi * 2 / 3)
            let barrel = SKShapeNode(circleOfRadius: 10)
            barrel.fillColor = SKColor(red: 0.72, green: 0.28, blue: 0.18, alpha: 1)
            barrel.strokeColor = .clear
            barrel.position = CGPoint(
                x: WorldPlace.barrelArena.point.x + cos(ang) * 45,
                y: WorldPlace.barrelArena.point.y + sin(ang) * 30
            )
            barrel.zPosition = 2
            root.addChild(barrel)
        }

        // Pond / wash
        let pond = SKSpriteNode(texture: TextureFactory.circle(color: Theme.water, diameter: 160, key: "wash-pond"), size: CGSize(width: 120, height: 70))
        pond.position = WorldPlace.washRack.point
        pond.zPosition = -2
        root.addChild(pond)

        let wellRing = SKShapeNode(circleOfRadius: 22)
        wellRing.strokeColor = Theme.fence
        wellRing.lineWidth = 3
        wellRing.fillColor = Theme.water.withAlphaComponent(0.5)
        wellRing.position = WorldPlace.well.point
        wellRing.zPosition = 1
        root.addChild(wellRing)

        // Town ring shops (painterly fronts)
        for place in WorldPlace.allCases where place.isShop || place == .townPlaza {
            let b = SKSpriteNode(
                texture: PainterlySprites.shopFront(seed: place.rawValue),
                size: CGSize(width: 88, height: 66)
            )
            b.position = place.point
            b.zPosition = 3
            root.addChild(b)
        }

        // Arenas
        for place in [WorldPlace.jumpArena, .dressageArena, .barrelArena, .raceTrack] {
            let ring = SKShapeNode(ellipseOf: CGSize(width: 160, height: 100))
            ring.strokeColor = Theme.fence
            ring.lineWidth = 3
            ring.fillColor = Theme.path.withAlphaComponent(0.35)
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
            let c = SKSpriteNode(texture: PainterlySprites.tree(seed: i), size: CGSize(width: 78, height: 96))
            c.position = p
            c.zPosition = 2
            root.addChild(c)
        }
        for i in 0..<4 {
            let apple = SKSpriteNode(texture: PainterlySprites.tree(seed: 10 + i), size: CGSize(width: 60, height: 74))
            apple.position = CGPoint(
                x: WorldPlace.orchard.point.x + CGFloat(i % 2) * 50 - 25,
                y: WorldPlace.orchard.point.y + CGFloat(i / 2) * 40 - 20
            )
            apple.zPosition = 2
            root.addChild(apple)
        }

        // Garden plot beds
        let gp = WorldPlace.gardenPlots.point
        for i in 0..<8 {
            let bed = SKShapeNode(rectOf: CGSize(width: 28, height: 18), cornerRadius: 3)
            bed.fillColor = SKColor(red: 0.42, green: 0.32, blue: 0.22, alpha: 0.85)
            bed.strokeColor = Theme.fence.withAlphaComponent(0.4)
            bed.lineWidth = 1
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
            sprite.colorBlendFactor = 0.15 + 0.25 * lawnHeight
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
        let road = SKSpriteNode(color: Theme.path, size: CGSize(width: len, height: 28))
        road.position = CGPoint(x: (from.x + to.x) / 2, y: (from.y + to.y) / 2)
        road.zRotation = atan2(dy, dx)
        road.zPosition = -6
        road.alpha = 0.85
        root.addChild(road)
    }
}
