import SpriteKit

/// Mounted rider — Ride and Rescue proportions; Metal soft-light material.
final class RiderNode: SKNode {
    private let sprite: SKSpriteNode

    init(look: PlayerLook) {
        let tex = PainterlySprites.rider(look: look)
        sprite = SKSpriteNode(texture: tex, size: CGSize(width: 70, height: 110))
        sprite.position = CGPoint(x: 14, y: 44)
        sprite.zPosition = 12
        GraphicsEngine.applyMaterial(sprite)
        sprite.shadowCastBitMask = GraphicsEngine.lightCategory
        super.init()
        addChild(sprite)
        name = "rider"
        zPosition = 12
    }

    func apply(look: PlayerLook) {
        sprite.texture = PainterlySprites.rider(look: look)
    }

    func syncBob(amount: CGFloat) {
        sprite.position.y = 44 + amount * 0.5
    }

    convenience init(profile: PlayerProfile) {
        self.init(look: profile.look)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
