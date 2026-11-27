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
        bodySprite = SKSpriteNode(texture: tex, size: CGSize(width: 306, height: 220))
        bodySprite.zPosition = 2
        GraphicsEngine.applyMaterial(bodySprite)
        bodySprite.shadowCastBitMask = GraphicsEngine.lightCategory

        // Soft rim overlay (additive depth — Horse Tales sun catch)
        highlight = SKSpriteNode(texture: tex, size: CGSize(width: 306, height: 220))
        highlight.zPosition = 3
        highlight.alpha = 0.20
        highlight.blendMode = .add
        highlight.color = SKColor(red: 1.0, green: 0.97, blue: 0.88, alpha: 1)
        highlight.colorBlendFactor = 0.48

        shadow = SKSpriteNode(
            texture: TextureFactory.softShadow(size: CGSize(width: 220, height: 48)),
            size: CGSize(width: 210, height: 46)
        )
        shadow.zPosition = 0
        shadow.position = CGPoint(x: 0, y: -72)
        shadow.alpha = 0.97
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
            let bobAmp: CGFloat = gait == .gallop ? 4.6 : gait == .canter ? 3.2 : gait == .trot ? 2.5 : 1.9
            let bob = sin(phase * 0.5) * bobAmp
            let pitch = sin(phase * 0.5) * (gait == .gallop ? 0.038 : 0.020)
            bodySprite.position.y = bob
            bodySprite.zRotation = pitch
            highlight.position.y = bob
            highlight.zRotation = pitch
            // Shadow breathes / squashes with stride for grounded depth
            let squash = 1.0 - abs(sin(phase * 0.5)) * 0.14
            shadow.xScale = squash * (0.88 + CGFloat(gait.speed) / 820)
            shadow.yScale = 0.92 + abs(sin(phase * 0.5)) * 0.08
            shadow.alpha = 0.68 + abs(sin(phase * 0.5)) * 0.22
            highlight.alpha = 0.12 + abs(sin(phase * 0.35)) * 0.08
        } else {
            bodySprite.position.y = 0
            highlight.position.y = 0
            shadow.xScale = 1
            shadow.yScale = 1
            shadow.alpha = 0.96
            highlight.alpha = 0.14
        }
    }
}
