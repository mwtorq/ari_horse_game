import SpriteKit

/// Full Metal/SpriteKit lighting + depth stack for Emerald Pasture.
/// Bare minimum = browser-equivalent; goal = Horse Tales depth + Ride and Rescue proportions.
enum GraphicsEngine {
    static let lightCategory: UInt32 = 1

    /// World z bands for painterly depth (far → near).
    enum Depth: CGFloat {
        case sky = -40
        case haze = -30
        case hills = -25
        case meadow = -12
        case path = -6
        case propsFar = 1
        case props = 4
        case actors = 50
        case fx = 80
        case hud = 900
    }

    @discardableResult
    static func installLighting(into scene: SKScene, camera: SKCameraNode) -> SKLightNode {
        scene.enumerateChildNodes(withName: "//keyLight") { node, _ in node.removeFromParent() }

        let key = SKLightNode()
        key.name = "keyLight"
        key.categoryBitMask = lightCategory
        // Warm sun + soft cool fill (ranch neutrals, not pink)
        key.lightColor = SKColor(red: 1.0, green: 0.97, blue: 0.90, alpha: 1)
        key.ambientColor = SKColor(red: 0.52, green: 0.60, blue: 0.56, alpha: 1)
        key.shadowColor = SKColor(red: 0.10, green: 0.16, blue: 0.22, alpha: 0.38)
        key.falloff = 0.0006
        camera.addChild(key)
        key.position = CGPoint(x: -140, y: 200)
        return key
    }

    static func applyMaterial(_ sprite: SKSpriteNode, lit: Bool = true, softEdge: Bool = true, meadow: Bool = false) {
        // filteringMode lives on SKTexture (not SKSpriteNode)
        sprite.texture?.filteringMode = .linear
        sprite.texture?.usesMipmaps = true
        if lit {
            sprite.lightingBitMask = lightCategory
            sprite.shadowedBitMask = lightCategory
        }
        if meadow {
            sprite.shader = MetalShaderLibrary.meadowGrain()
        } else if softEdge {
            sprite.shader = MetalShaderLibrary.softPainterlyLight()
        }
    }

    static func applyHaze(_ sprite: SKSpriteNode) {
        sprite.texture?.filteringMode = .linear
        sprite.shader = MetalShaderLibrary.atmosphericHaze()
        sprite.alpha = 0.85
    }

    /// Large soft meadow plane — replaces Minecraft checker tiles.
    static func makeMeadowPlane(worldSize: CGSize) -> SKNode {
        let root = SKNode()
        root.name = "meadowPlane"
        root.zPosition = Depth.meadow.rawValue

        let tex = TextureFactory.meadowAtlas()
        // Two slightly offset layers for organic depth (no grid)
        let base = SKSpriteNode(texture: tex, size: CGSize(width: worldSize.width * 1.05, height: worldSize.height * 0.72))
        base.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.32)
        base.zPosition = 0
        applyMaterial(base, lit: true, softEdge: false, meadow: true)
        root.addChild(base)

        let mid = SKSpriteNode(texture: TextureFactory.meadowAtlas(seed: 99), size: CGSize(width: worldSize.width * 0.95, height: worldSize.height * 0.55))
        mid.position = CGPoint(x: worldSize.width / 2 + 40, y: worldSize.height * 0.28)
        mid.zPosition = 1
        mid.alpha = 0.55
        mid.blendMode = .alpha
        applyMaterial(mid, lit: true, softEdge: false, meadow: true)
        root.addChild(mid)

        // Soft near-camera grass haze (breaks remaining flatness)
        let near = SKSpriteNode(texture: TextureFactory.meadowAtlas(seed: 21), size: CGSize(width: worldSize.width * 1.1, height: worldSize.height * 0.28))
        near.position = CGPoint(x: worldSize.width / 2 - 30, y: worldSize.height * 0.12)
        near.zPosition = 2
        near.alpha = 0.32
        near.blendMode = .alpha
        applyMaterial(near, lit: true, softEdge: false, meadow: true)
        root.addChild(near)

        return root
    }

    static func makeHillBand(worldSize: CGSize) -> SKNode {
        let root = SKNode()
        root.name = "hillBand"
        root.zPosition = Depth.hills.rawValue

        let tex = PainterlySprites.distantHills()
        let hills = SKSpriteNode(texture: tex, size: CGSize(width: worldSize.width * 1.02, height: worldSize.height * 0.32))
        hills.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.56)
        hills.zPosition = 0
        applyHaze(hills)
        root.addChild(hills)

        // Soft atmospheric fog strip between hills and meadow (browser depth cue)
        let fog = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.78, green: 0.86, blue: 0.90, alpha: 1),
                size: CGSize(width: 128, height: 48),
                corner: 20,
                key: "atm-fog-v6"
            ),
            size: CGSize(width: worldSize.width * 1.05, height: worldSize.height * 0.10)
        )
        fog.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.46)
        fog.zPosition = 1
        fog.alpha = 0.28
        fog.blendMode = .alpha
        fog.texture?.filteringMode = .linear
        root.addChild(fog)

        return root
    }

    static func configureView(_ view: SKView) {
        view.ignoresSiblingOrder = true
        view.shouldCullNonVisibleNodes = true
        view.preferredFramesPerSecond = 60
        view.showsFPS = false
        view.showsNodeCount = false
        view.isAsynchronous = true
        view.allowsTransparency = true
        // Prefer Metal continuous rendering for shader materials
        view.isPaused = false
    }
}
