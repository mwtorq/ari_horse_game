import SpriteKit

/// Mounted rider — Ride and Rescue proportions; Metal soft-light material.
final class RiderNode: SKNode {
    private let sprite: SKSpriteNode

    init(look: PlayerLook) {
        let tex = PainterlySprites.rider(look: look)
        sprite = SKSpriteNode(texture: tex, size: CGSize(width: 76, height: 118))
        sprite.position = CGPoint(x: 16, y: 48)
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
        // Follow horse stride with soft lag so rider never looks glued/stiff
        sprite.position.y = 48 + amount * 0.62
        sprite.zRotation = amount * 0.012
    }

    convenience init(profile: PlayerProfile) {
        self.init(look: profile.look)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
