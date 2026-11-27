import SpriteKit

/// Mounted rider — Ride and Rescue proportions (long legs, narrow waist); ranch neutrals.
final class RiderNode: SKNode {
    private let sprite: SKSpriteNode

    init(look: PlayerLook) {
        let tex = PainterlySprites.rider(look: look)
        sprite = SKSpriteNode(texture: tex, size: CGSize(width: 56, height: 88))
        sprite.position = CGPoint(x: 10, y: 36)
        sprite.zPosition = 12
        super.init()
        addChild(sprite)
        name = "rider"
        zPosition = 12
    }

    func apply(look: PlayerLook) {
        sprite.texture = PainterlySprites.rider(look: look)
    }

    /// Bridge older PlayerProfile call sites.
    convenience init(profile: PlayerProfile) {
        self.init(look: profile.look)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
