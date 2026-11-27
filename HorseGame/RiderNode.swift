import SpriteKit

/// Mounted rider — Ride and Rescue proportions; Metal soft-light material.
final class RiderNode: SKNode {
    private let sprite: SKSpriteNode
    private let rim: SKSpriteNode

    init(look: PlayerLook) {
        let tex = PainterlySprites.rider(look: look)
        sprite = SKSpriteNode(texture: tex, size: CGSize(width: 98, height: 148))
        sprite.position = CGPoint(x: 22, y: 62)
        sprite.zPosition = 12
        GraphicsEngine.applyMaterial(sprite)
        sprite.shadowCastBitMask = GraphicsEngine.lightCategory
        rim = SKSpriteNode(texture: tex, size: CGSize(width: 98, height: 148))
        rim.position = sprite.position
        rim.zPosition = 13
        rim.alpha = 0.14
        rim.blendMode = .add
        rim.color = SKColor(red: 1.0, green: 0.975, blue: 0.88, alpha: 1)
        rim.colorBlendFactor = 0.46
        super.init()
        addChild(sprite)
        addChild(rim)
        name = "rider"
        zPosition = 12
    }

    func apply(look: PlayerLook) {
        let tex = PainterlySprites.rider(look: look)
        sprite.texture = tex
        rim.texture = tex
    }

    func syncBob(amount: CGFloat) {
        // Follow horse stride with soft lag so rider never looks glued/stiff
        let y = 62 + amount * 0.62
        let rot = amount * 0.012
        sprite.position.y = y
        sprite.zRotation = rot
        rim.position.y = y
        rim.zRotation = rot
        rim.alpha = 0.12 + min(0.08, abs(amount) * 0.025)
    }

    convenience init(profile: PlayerProfile) {
        self.init(look: profile.look)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
