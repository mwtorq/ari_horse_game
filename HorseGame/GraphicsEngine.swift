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
        scene.enumerateChildNodes(withName: "//fillLight") { node, _ in node.removeFromParent() }

        let key = SKLightNode()
        key.name = "keyLight"
        key.categoryBitMask = lightCategory
        // Horse Tales warm sun (ranch neutrals, not pink)
        key.lightColor = SKColor(red: 1.0, green: 0.978, blue: 0.86, alpha: 1)
        key.ambientColor = SKColor(red: 0.50, green: 0.58, blue: 0.54, alpha: 1)
        key.shadowColor = SKColor(red: 0.06, green: 0.12, blue: 0.20, alpha: 0.50)
        key.falloff = 0.00032
        camera.addChild(key)
        key.position = CGPoint(x: -200, y: 260)

        // Soft cool fill from opposite side (Ride and Rescue depth)
        let fill = SKLightNode()
        fill.name = "fillLight"
        fill.categoryBitMask = lightCategory
        fill.lightColor = SKColor(red: 0.66, green: 0.84, blue: 0.98, alpha: 0.66)
        fill.ambientColor = .clear
        fill.shadowColor = .clear
        fill.falloff = 0.00085
        camera.addChild(fill)
        fill.position = CGPoint(x: 220, y: 50)

        return key
    }

    /// Day-clock grade: warm noon → cool dusk (syncs SKLightNode with nightTint).
    static func syncDayLighting(camera: SKCameraNode, skyBlend: Double) {
        guard let key = camera.childNode(withName: "keyLight") as? SKLightNode else { return }
        let night = CGFloat(max(0, min(1, skyBlend)))
        // Day: warm cream sun; night: cool indigo key + lifted ambient
        key.lightColor = SKColor(
            red: 1.0 - night * 0.38,
            green: 0.96 - night * 0.42,
            blue: 0.86 - night * 0.12,
            alpha: 1
        )
        key.ambientColor = SKColor(
            red: 0.48 - night * 0.20,
            green: 0.56 - night * 0.14,
            blue: 0.54 + night * 0.16,
            alpha: 1
        )
        key.shadowColor = SKColor(red: 0.05, green: 0.08, blue: 0.22, alpha: 0.36 + night * 0.28)
        if let fill = camera.childNode(withName: "fillLight") as? SKLightNode {
            fill.lightColor = SKColor(red: 0.52 + night * 0.18, green: 0.62 + night * 0.08, blue: 0.92, alpha: 0.42 + night * 0.20)
        }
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
            mid.alpha = 0.62
        mid.blendMode = .alpha
        applyMaterial(mid, lit: true, softEdge: false, meadow: true)
        root.addChild(mid)

        // Soft near-camera grass haze (breaks remaining flatness)
        let near = SKSpriteNode(texture: TextureFactory.meadowAtlas(seed: 21), size: CGSize(width: worldSize.width * 1.1, height: worldSize.height * 0.30))
        near.position = CGPoint(x: worldSize.width / 2 - 30, y: worldSize.height * 0.12)
        near.zPosition = 2
        near.alpha = 0.40
        near.blendMode = .alpha
        applyMaterial(near, lit: true, softEdge: false, meadow: true)
        root.addChild(near)

        // Sparse flower/bush accents (Horse Tales meadow life — not a tile grid)
        let bushSpots: [CGPoint] = [
            CGPoint(x: worldSize.width * 0.10, y: worldSize.height * 0.18),
            CGPoint(x: worldSize.width * 0.12, y: worldSize.height * 0.20),
            CGPoint(x: worldSize.width * 0.18, y: worldSize.height * 0.22),
            CGPoint(x: worldSize.width * 0.22, y: worldSize.height * 0.14),
            CGPoint(x: worldSize.width * 0.26, y: worldSize.height * 0.30),
            CGPoint(x: worldSize.width * 0.32, y: worldSize.height * 0.16),
            CGPoint(x: worldSize.width * 0.36, y: worldSize.height * 0.32),
            CGPoint(x: worldSize.width * 0.40, y: worldSize.height * 0.26),
            CGPoint(x: worldSize.width * 0.48, y: worldSize.height * 0.24),
            CGPoint(x: worldSize.width * 0.52, y: worldSize.height * 0.16),
            CGPoint(x: worldSize.width * 0.56, y: worldSize.height * 0.28),
            CGPoint(x: worldSize.width * 0.62, y: worldSize.height * 0.14),
            CGPoint(x: worldSize.width * 0.66, y: worldSize.height * 0.30),
            CGPoint(x: worldSize.width * 0.70, y: worldSize.height * 0.22),
            CGPoint(x: worldSize.width * 0.74, y: worldSize.height * 0.20),
            CGPoint(x: worldSize.width * 0.82, y: worldSize.height * 0.26),
            CGPoint(x: worldSize.width * 0.88, y: worldSize.height * 0.18),
            CGPoint(x: worldSize.width * 0.92, y: worldSize.height * 0.24)
        ]
        for (i, p) in bushSpots.enumerated() {
            let b = SKSpriteNode(texture: PainterlySprites.bush(seed: i), size: CGSize(width: 48 + CGFloat(i % 3) * 12, height: 32 + CGFloat(i % 2) * 10))
            b.position = p
            b.zPosition = 3
            b.alpha = 0.86
            applyMaterial(b, lit: true, softEdge: true)
            root.addChild(b)
        }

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
                color: SKColor(red: 0.88, green: 0.86, blue: 0.74, alpha: 1),
                size: CGSize(width: 128, height: 48),
                corner: 20,
                key: "atm-fog-v10"
            ),
            size: CGSize(width: worldSize.width * 1.05, height: worldSize.height * 0.15)
        )
        fog.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.46)
        fog.zPosition = 1
        fog.alpha = 0.40
        fog.blendMode = .alpha
        fog.texture?.filteringMode = .linear
        root.addChild(fog)
        // Soft secondary mist band (Horse Tales layered atmosphere)
        let mist = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.80, green: 0.88, blue: 0.94, alpha: 1),
                size: CGSize(width: 128, height: 40),
                corner: 18,
                key: "atm-mist-v3"
            ),
            size: CGSize(width: worldSize.width * 1.08, height: worldSize.height * 0.09)
        )
        mist.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.52)
        mist.zPosition = 2
        mist.alpha = 0.22
        mist.blendMode = .alpha
        mist.texture?.filteringMode = .linear
        root.addChild(mist)
        // Soft near-horizon cream lift
        let lift = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.94, green: 0.90, blue: 0.78, alpha: 1),
                size: CGSize(width: 128, height: 36),
                corner: 16,
                key: "atm-lift-v2"
            ),
            size: CGSize(width: worldSize.width * 1.1, height: worldSize.height * 0.055)
        )
        lift.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.49)
        lift.zPosition = 3
        lift.alpha = 0.14
        lift.blendMode = .alpha
        lift.texture?.filteringMode = .linear
        root.addChild(lift)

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
