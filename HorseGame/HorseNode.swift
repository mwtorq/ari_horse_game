import SpriteKit

/// Ride and Rescue proportions: slender connected Morgan (B6 painterly rewrite).
final class HorseNode: SKNode {
    private let bodySprite: SKSpriteNode
    private let legs: [SKSpriteNode]
    private var phase: CGFloat = 0
    private(set) var gait: Gait = .halt
    var heading: CGFloat = 1
    private let coat: MorganCoat

    init(coat: MorganCoat) {
        self.coat = coat
        let tex = PainterlySprites.horse(coat: coat)
        bodySprite = SKSpriteNode(texture: tex, size: CGSize(width: 188, height: 142))
        bodySprite.zPosition = 2

        var built: [SKSpriteNode] = []
        let colors = Theme.horseCoat(coat)
        let legTex = TextureFactory.softRect(
            color: colors.body,
            size: CGSize(width: 10, height: 36),
            corner: 4,
            key: "leg-slim-\(coat.rawValue)"
        )
        // Subtle animated legs under painterly body (connected look; low contrast).
        for x in [-36, -16, 18, 38] as [CGFloat] {
            let leg = SKSpriteNode(texture: legTex, size: CGSize(width: 8, height: 32))
            leg.anchorPoint = CGPoint(x: 0.5, y: 1)
            leg.position = CGPoint(x: x, y: -28)
            leg.zPosition = 1
            leg.alpha = 0.55
            built.append(leg)
        }
        legs = built

        super.init()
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
            let amp: CGFloat = gait == .gallop ? 0.38 : gait == .piaffe ? 0.32 : gait == .canter ? 0.3 : 0.22
            for (i, leg) in legs.enumerated() {
                let offset: CGFloat
                switch gait {
                case .halt: offset = 0
                case .walk, .trot, .passage: offset = (i == 0 || i == 3) ? 0 : .pi
                case .piaffe: offset = CGFloat(i) * (.pi / 2)
                case .pirouette: offset = CGFloat(i) * 0.4
                case .canter, .gallop: offset = CGFloat(i) * 0.55
                }
                leg.zRotation = sin(phase + offset) * amp
            }
            bodySprite.position.y = sin(phase * 0.5) * (gait == .gallop ? 2.8 : 1.6)
        } else {
            for leg in legs { leg.zRotation = 0 }
            bodySprite.position.y = 0
        }
    }
}
