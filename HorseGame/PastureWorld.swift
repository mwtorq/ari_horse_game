import SpriteKit

/// Static pasture fallback — same painterly meadow planes as RanchWorld (no block tiles).
enum PastureWorld {
    static let worldSize = CGSize(width: 3200, height: 2200)

    @discardableResult
    static func build(into parent: SKNode, farmName: String) -> SKNode {
        let root = SKNode()
        root.name = "world"
        parent.addChild(root)

        let skyWash = SKSpriteNode(
            texture: PainterlySprites.skyWash(),
            size: CGSize(width: worldSize.width, height: worldSize.height * 0.55)
        )
        skyWash.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.72)
        skyWash.zPosition = GraphicsEngine.Depth.sky.rawValue
        skyWash.texture?.filteringMode = .linear
        root.addChild(skyWash)

        let skyBot = SKSpriteNode(color: Theme.skyBottom, size: CGSize(width: worldSize.width, height: worldSize.height * 0.4))
        skyBot.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.42)
        skyBot.zPosition = GraphicsEngine.Depth.sky.rawValue + 1
        root.addChild(skyBot)

        root.addChild(GraphicsEngine.makeHillBand(worldSize: worldSize))
        root.addChild(GraphicsEngine.makeMeadowPlane(worldSize: worldSize))

        let path = SKSpriteNode(
            texture: TextureFactory.softPath(length: 160, width: 40),
            size: CGSize(width: 140, height: 620)
        )
        path.position = CGPoint(x: worldSize.width * 0.42, y: 420)
        path.zPosition = GraphicsEngine.Depth.path.rawValue
        path.alpha = 0.92
        GraphicsEngine.applyMaterial(path)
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
        barn.zPosition = GraphicsEngine.Depth.props.rawValue
        barn.name = "barn"

        let body = SKSpriteNode(texture: PainterlySprites.barn(), size: CGSize(width: 294, height: 216))
        GraphicsEngine.applyMaterial(body)
        body.shadowCastBitMask = GraphicsEngine.lightCategory
        barn.addChild(body)

        let sign = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        sign.text = farmName
        sign.fontSize = 16
        sign.fontColor = Theme.hudInk
        sign.verticalAlignmentMode = .center
        sign.position = CGPoint(x: 0, y: 112)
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
            let rail = SKSpriteNode(
                texture: TextureFactory.softRect(color: Theme.fence, size: CGSize(width: 64, height: 12), corner: 4, key: "fence-rail-v6"),
                size: CGSize(width: len, height: 11)
            )
            rail.position = CGPoint(x: (x1 + x2) / 2, y: (y1 + y2) / 2)
            rail.zRotation = atan2(dy, dx)
            rail.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(rail)
            root.addChild(rail)
        }
    }

    private static func addPond(to root: SKNode) {
        let pond = SKSpriteNode(
            texture: TextureFactory.circle(color: Theme.water, diameter: 240, key: "pond-v5"),
            size: CGSize(width: 220, height: 140)
        )
        pond.position = CGPoint(x: worldSize.width * 0.72, y: 380)
        pond.zPosition = GraphicsEngine.Depth.meadow.rawValue + 3
        pond.name = "pond"
        GraphicsEngine.applyMaterial(pond)
        root.addChild(pond)
    }

    private static func addTrees(to root: SKNode) {
        let spots: [CGPoint] = [
            CGPoint(x: 220, y: 520), CGPoint(x: 480, y: 980), CGPoint(x: 1100, y: 700),
            CGPoint(x: 1600, y: 1100), CGPoint(x: 2500, y: 600), CGPoint(x: 2800, y: 1000),
            CGPoint(x: 900, y: 300), CGPoint(x: 2100, y: 280)
        ]
        for (i, p) in spots.enumerated() {
            let tree = SKSpriteNode(texture: PainterlySprites.tree(seed: i), size: CGSize(width: 108, height: 132))
            tree.position = p
            tree.zPosition = GraphicsEngine.Depth.props.rawValue
            GraphicsEngine.applyMaterial(tree)
            tree.shadowCastBitMask = GraphicsEngine.lightCategory
            root.addChild(tree)
        }
    }
}
