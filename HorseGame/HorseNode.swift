import SpriteKit

/// Ride and Rescue slender Morgan — multi-layer lit sprite + soft contact shadow.
final class HorseNode: SKNode {
    private let bodySprite: SKSpriteNode
    private let shadow: SKSpriteNode
    private let highlight: SKSpriteNode
    private var phase: CGFloat = 0
    private(set) var gait: Gait = .halt
    var heading: CGFloat = 1

    init(coat: MorganCoat) {
        let tex = PainterlySprites.horse(coat: coat)
        bodySprite = SKSpriteNode(texture: tex, size: CGSize(width: 286, height: 204))
        bodySprite.zPosition = 2
        GraphicsEngine.applyMaterial(bodySprite)
        bodySprite.shadowCastBitMask = GraphicsEngine.lightCategory

        // Soft rim overlay (additive depth)
        highlight = SKSpriteNode(texture: tex, size: CGSize(width: 286, height: 204))
        highlight.zPosition = 3
        highlight.alpha = 0.15
        highlight.blendMode = .add
        highlight.color = SKColor(red: 1.0, green: 0.96, blue: 0.86, alpha: 1)
        highlight.colorBlendFactor = 0.40

        shadow = SKSpriteNode(
            texture: TextureFactory.softShadow(size: CGSize(width: 220, height: 48)),
            size: CGSize(width: 186, height: 40)
        )
        shadow.zPosition = 0
        shadow.position = CGPoint(x: 0, y: -64)
        shadow.alpha = 0.95
        shadow.lightingBitMask = 0

        super.init()
        addChild(shadow)
        addChild(bodySprite)
        addChild(highlight)
        name = "horse"
        zPosition = GraphicsEngine.Depth.actors.rawValue
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func setGait(_ next: Gait) { gait = next }

    func apply(coat: MorganCoat) {
        let tex = PainterlySprites.horse(coat: coat)
        bodySprite.texture = tex
        highlight.texture = tex
    }

    func update(deltaTime: CGFloat) {
        xScale = heading >= 0 ? 1 : -1
        let hz = gait.strideHz
        if hz > 0 {
            phase += deltaTime * hz * (.pi * 2)
            let bobAmp: CGFloat = gait == .gallop ? 4.4 : gait == .canter ? 3.0 : gait == .trot ? 2.4 : 1.8
            let bob = sin(phase * 0.5) * bobAmp
            let pitch = sin(phase * 0.5) * (gait == .gallop ? 0.035 : 0.018)
            bodySprite.position.y = bob
            bodySprite.zRotation = pitch
            highlight.position.y = bob
            highlight.zRotation = pitch
            // Shadow breathes / squashes with stride for grounded depth
            let squash = 1.0 - abs(sin(phase * 0.5)) * 0.12
            shadow.xScale = squash * (0.90 + CGFloat(gait.speed) / 850)
            shadow.alpha = 0.70 + abs(sin(phase * 0.5)) * 0.20
            highlight.alpha = 0.11 + abs(sin(phase * 0.35)) * 0.07
        } else {
            bodySprite.position.y = 0
            highlight.position.y = 0
            shadow.xScale = 1
            shadow.alpha = 0.95
            highlight.alpha = 0.12
        }
    }
}
