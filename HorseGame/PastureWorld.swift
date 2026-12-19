import SpriteKit

/// Static pasture: grass tiles, barn, fence, pond, trees. Built once; culled by SKView.
enum PastureWorld {
    static let worldSize = CGSize(width: 3200, height: 2200)

    @discardableResult
    static func build(into parent: SKNode, farmName: String) -> SKNode {
        let root = SKNode()
        root.name = "world"
        parent.addChild(root)

        // Sky gradient as two large soft rects behind grass.
        let skyTop = SKSpriteNode(color: Theme.skyTop, size: CGSize(width: worldSize.width, height: worldSize.height * 0.55))
        skyTop.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.72)
        skyTop.zPosition = -20
        root.addChild(skyTop)

        let skyBot = SKSpriteNode(color: Theme.skyBottom, size: CGSize(width: worldSize.width, height: worldSize.height * 0.4))
        skyBot.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.42)
        skyBot.zPosition = -19
        root.addChild(skyBot)

        let tile = TextureFactory.grassTile(seed: 42)
        let tileSize: CGFloat = 256
        let cols = Int(ceil(worldSize.width / tileSize))
        let rows = Int(ceil(worldSize.height * 0.65 / tileSize))
        for r in 0..<rows {
            for c in 0..<cols {
                let node = SKSpriteNode(texture: tile, size: CGSize(width: tileSize, height: tileSize))
                node.position = CGPoint(
                    x: CGFloat(c) * tileSize + tileSize / 2,
                    y: CGFloat(r) * tileSize + tileSize / 2
                )
                node.zPosition = -10
                // Checker tint without extra textures.
                if (r + c) % 2 == 0 {
                    node.color = Theme.grassDark
                    node.colorBlendFactor = 0.12
                }
                root.addChild(node)
            }
        }

        // Path to barn.
        let path = SKSpriteNode(color: Theme.path, size: CGSize(width: 140, height: 620))
        path.position = CGPoint(x: worldSize.width * 0.42, y: 420)
        path.zPosition = -5
        path.alpha = 0.85
        root.addChild(path)

        addBarn(to: root, farmName: farmName)
        addFence(to: root)
        addPond(to: root)
        addTrees(to: root)

        return root
    }

    private static func addBarn(to root: SKNode, farmName: String) {
        let barn = SKNode()
        barn.position = CGPoint(x: worldSize.width * 0.42, y: 860)
        barn.zPosition = 2
        barn.name = "barn"

        let body = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.barnRed, size: CGSize(width: 280, height: 160), corner: 6, key: "barn-body"),
            size: CGSize(width: 260, height: 140)
        )
        barn.addChild(body)

        let roof = SKSpriteNode(
            texture: TextureFactory.softRect(color: SKColor(red: 0.45, green: 0.22, blue: 0.18, alpha: 1), size: CGSize(width: 300, height: 70), corner: 4, key: "barn-roof"),
            size: CGSize(width: 290, height: 60)
        )
        roof.position = CGPoint(x: 0, y: 88)
        barn.addChild(roof)

        let door = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.barnTrim, size: CGSize(width: 70, height: 90), corner: 4, key: "barn-door"),
            size: CGSize(width: 64, height: 82)
        )
        door.position = CGPoint(x: 0, y: -20)
        barn.addChild(door)

        let sign = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        sign.text = farmName
        sign.fontSize = 16
        sign.fontColor = Theme.hudInk
        sign.verticalAlignmentMode = .center
        sign.position = CGPoint(x: 0, y: 48)
        sign.zPosition = 5
        barn.addChild(sign)

        root.addChild(barn)
    }

    private static func addFence(to root: SKNode) {
        let margin: CGFloat = 80
        let posts: [(CGFloat, CGFloat, CGFloat, CGFloat)] = [
            (margin, margin, worldSize.width - margin, margin),
            (margin, worldSize.height * 0.62, worldSize.width - margin, worldSize.height * 0.62),
            (margin, margin, margin, worldSize.height * 0.62),
            (worldSize.width - margin, margin, worldSize.width - margin, worldSize.height * 0.62)
        ]
        for (x1, y1, x2, y2) in posts {
            let dx = x2 - x1
            let dy = y2 - y1
            let len = hypot(dx, dy)
            let rail = SKSpriteNode(color: Theme.fence, size: CGSize(width: len, height: 8))
            rail.position = CGPoint(x: (x1 + x2) / 2, y: (y1 + y2) / 2)
            rail.zRotation = atan2(dy, dx)
            rail.zPosition = 1
            root.addChild(rail)
        }
    }

    private static func addPond(to root: SKNode) {
        let pond = SKSpriteNode(
            texture: TextureFactory.circle(color: Theme.water, diameter: 220, key: "pond"),
            size: CGSize(width: 220, height: 140)
        )
        pond.position = CGPoint(x: worldSize.width * 0.72, y: 380)
        pond.zPosition = -4
        pond.name = "pond"
        root.addChild(pond)
    }

    private static func addTrees(to root: SKNode) {
        let spots: [CGPoint] = [
            CGPoint(x: 220, y: 520), CGPoint(x: 480, y: 980), CGPoint(x: 1100, y: 700),
            CGPoint(x: 1600, y: 1100), CGPoint(x: 2500, y: 600), CGPoint(x: 2800, y: 1000),
            CGPoint(x: 900, y: 300), CGPoint(x: 2100, y: 280)
        ]
        let canopy = TextureFactory.circle(color: SKColor(red: 0.28, green: 0.55, blue: 0.30, alpha: 1), diameter: 90, key: "canopy")
        let trunk = TextureFactory.softRect(color: SKColor(red: 0.45, green: 0.30, blue: 0.18, alpha: 1), size: CGSize(width: 16, height: 40), corner: 4, key: "trunk")
        for p in spots {
            let tree = SKNode()
            tree.position = p
            tree.zPosition = 3
            let t = SKSpriteNode(texture: trunk, size: CGSize(width: 14, height: 36))
            t.position = CGPoint(x: 0, y: 10)
            let c = SKSpriteNode(texture: canopy, size: CGSize(width: 78, height: 78))
            c.position = CGPoint(x: 0, y: 48)
            tree.addChild(t)
            tree.addChild(c)
            root.addChild(tree)
        }
    }
}
