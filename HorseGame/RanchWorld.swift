import SpriteKit

/// Expanded Emerald Pasture map with town, arenas, wild meadow (B5 hubs).
enum RanchWorld {
    static let worldSize = CGSize(width: 3800, height: 2200)

    @discardableResult
    static func build(into parent: SKNode, farmName: String, weathered: Double) -> SKNode {
        let root = SKNode()
        root.name = "ranch"
        parent.addChild(root)

        let skyTop = SKSpriteNode(color: Theme.skyTop, size: CGSize(width: worldSize.width, height: worldSize.height * 0.5))
        skyTop.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.75)
        skyTop.zPosition = -20
        root.addChild(skyTop)
        let skyBot = SKSpriteNode(color: Theme.skyBottom, size: CGSize(width: worldSize.width, height: worldSize.height * 0.45))
        skyBot.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.4)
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

        // House block
        let house = SKSpriteNode(
            texture: TextureFactory.softRect(color: SKColor(red: 0.82, green: 0.72, blue: 0.55, alpha: 1), size: CGSize(width: 140, height: 100), corner: 8, key: "house"),
            size: CGSize(width: 130, height: 90)
        )
        house.position = WorldPlace.house.point
        house.zPosition = 4
        root.addChild(house)

        // Pond / wash
        let pond = SKSpriteNode(texture: TextureFactory.circle(color: Theme.water, diameter: 160, key: "wash-pond"), size: CGSize(width: 120, height: 70))
        pond.position = WorldPlace.washRack.point
        pond.zPosition = -2
        root.addChild(pond)

        // Town ring shops as soft buildings
        for place in WorldPlace.allCases where place.isShop || place == .townPlaza {
            let b = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: SKColor(red: 0.72, green: 0.58, blue: 0.42, alpha: 1),
                    size: CGSize(width: 90, height: 70),
                    corner: 6,
                    key: "shop-\(place.rawValue)"
                ),
                size: CGSize(width: 80, height: 60)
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

        // Trees
        let canopy = TextureFactory.circle(color: SKColor(red: 0.28, green: 0.55, blue: 0.30, alpha: 1), diameter: 90, key: "canopy2")
        for p in [CGPoint(x: 300, y: 700), CGPoint(x: 1700, y: 1300), CGPoint(x: 3100, y: 900), CGPoint(x: 3500, y: 1500), CGPoint(x: 900, y: 400)] {
            let c = SKSpriteNode(texture: canopy, size: CGSize(width: 70, height: 70))
            c.position = p
            c.zPosition = 2
            root.addChild(c)
        }

        return root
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
