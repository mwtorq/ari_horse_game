import SpriteKit

/// Mounted rider — Ride and Rescue proportions (long legs, narrow waist); ranch neutrals.
final class RiderNode: SKNode {
    init(look: PlayerLook) {
        super.init()
        let tex = PainterlySprites.rider(look: look)
        let sprite = SKSpriteNode(texture: tex, size: CGSize(width: 56, height: 88))
        sprite.position = CGPoint(x: 10, y: 36)
        sprite.zPosition = 12
        addChild(sprite)
        name = "rider"
        zPosition = 12
    }

    /// Bridge older PlayerProfile call sites.
    convenience init(profile: PlayerProfile) {
        self.init(look: profile.look)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
