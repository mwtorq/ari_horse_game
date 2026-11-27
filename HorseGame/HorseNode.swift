import SpriteKit

/// Ride and Rescue proportions: slender connected Morgan with soft shadow + fluid gait.
final class HorseNode: SKNode {
    private let bodySprite: SKSpriteNode
    private let shadow: SKSpriteNode
    private let legs: [SKSpriteNode]
    private var phase: CGFloat = 0
    private(set) var gait: Gait = .halt
    var heading: CGFloat = 1
    private let coat: MorganCoat

    init(coat: MorganCoat) {
        self.coat = coat
        let tex = PainterlySprites.horse(coat: coat)
        bodySprite = SKSpriteNode(texture: tex, size: CGSize(width: 210, height: 158))
        bodySprite.zPosition = 2

        shadow = SKSpriteNode(texture: TextureFactory.softShadow(size: CGSize(width: 180, height: 40)), size: CGSize(width: 150, height: 32))
        shadow.zPosition = 0
        shadow.position = CGPoint(x: 0, y: -52)
        shadow.alpha = 0.9

        var built: [SKSpriteNode] = []
        let colors = Theme.horseCoat(coat)
        let legTex = TextureFactory.softRect(
            color: colors.body.withAlphaComponent(0.55),
            size: CGSize(width: 12, height: 40),
            corner: 5,
            key: "leg-slim-v4-\(coat.rawValue)"
        )
        // Subtle animated legs under painterly body (soft AA; low contrast).
        for x in [-40, -18, 20, 42] as [CGFloat] {
            let leg = SKSpriteNode(texture: legTex, size: CGSize(width: 7, height: 34))
            leg.anchorPoint = CGPoint(x: 0.5, y: 1)
            leg.position = CGPoint(x: x, y: -30)
            leg.zPosition = 1
            leg.alpha = 0.4
            built.append(leg)
        }
        legs = built

        super.init()
        addChild(shadow)
        addChild(bodySprite)
        legs.forEach { addChild($0) }
        name = "horse"
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func setGait(_ next: Gait) { gait = next }

    func apply(coat: MorganCoat) {
        bodySprite.texture = PainterlySprites.horse(coat: coat)
    }

    func update(deltaTime: CGFloat) {
        xScale = heading >= 0 ? 1 : -1
        let hz = gait.strideHz
        if hz > 0 {
            phase += deltaTime * hz * (.pi * 2)
            let amp: CGFloat = gait == .gallop ? 0.42 : gait == .piaffe ? 0.34 : gait == .canter ? 0.32 : 0.24
            for (i, leg) in legs.enumerated() {
                let offset: CGFloat
                switch gait {
                case .halt: offset = 0
                case .walk, .trot, .passage: offset = (i == 0 || i == 3) ? 0 : .pi
                case .piaffe: offset = CGFloat(i) * (.pi / 2)
                case .pirouette: offset = CGFloat(i) * 0.4
                case .canter, .gallop: offset = CGFloat(i) * 0.55
                }
                // Smooth easing on leg swing
                let swing = sin(phase + offset)
                leg.zRotation = swing * amp
            }
            let bobAmp: CGFloat = gait == .gallop ? 3.4 : gait == .canter ? 2.4 : 1.8
            bodySprite.position.y = sin(phase * 0.5) * bobAmp
            // Shadow breathes with stride for depth
            let squash = 1.0 - abs(sin(phase * 0.5)) * 0.08
            shadow.xScale = squash * (0.95 + CGFloat(gait.speed) / 800)
            shadow.alpha = 0.75 + abs(sin(phase * 0.5)) * 0.15
        } else {
            for leg in legs { leg.zRotation = 0 }
            bodySprite.position.y = 0
            shadow.xScale = 1
            shadow.alpha = 0.9
        }
    }
}
