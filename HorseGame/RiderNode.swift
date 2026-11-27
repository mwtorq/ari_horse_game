import SpriteKit

/// Mounted rider (slim Barbie proportions). Helmet on while mounted.
final class RiderNode: SKNode {
    init(profile: PlayerProfile) {
        super.init()
        let skin = profile.skin == .light ? Theme.skinLight : Theme.skinDark
        let hair: SKColor = {
            switch profile.hair {
            case .brown: return Theme.hairBrown
            case .black: return Theme.hairBlack
            case .blonde: return Theme.hairBlonde
            }
        }()

        let torso = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.shirtRedPlaid, size: CGSize(width: 28, height: 34), corner: 8, key: "rider-torso"),
            size: CGSize(width: 24, height: 30)
        )
        torso.position = CGPoint(x: 6, y: 28)
        torso.zPosition = 10

        let head = SKSpriteNode(
            texture: TextureFactory.circle(color: skin, diameter: 22, key: "rider-head-\(profile.skin.rawValue)"),
            size: CGSize(width: 18, height: 18)
        )
        head.position = CGPoint(x: 6, y: 50)
        head.zPosition = 11

        let hairNode = SKSpriteNode(
            texture: TextureFactory.softRect(color: hair, size: CGSize(width: 22, height: 20), corner: 8, key: "rider-hair-\(profile.hair.rawValue)"),
            size: CGSize(width: 18, height: 16)
        )
        hairNode.position = CGPoint(x: 0, y: 4)
        head.addChild(hairNode)

        let helmet = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.helmet, size: CGSize(width: 24, height: 14), corner: 6, key: "rider-helmet"),
            size: CGSize(width: 20, height: 12)
        )
        helmet.position = CGPoint(x: 0, y: 8)
        helmet.zPosition = 2
        head.addChild(helmet)

        let legL = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.pantsJods, size: CGSize(width: 12, height: 28), corner: 4, key: "rider-jods"),
            size: CGSize(width: 10, height: 24)
        )
        legL.position = CGPoint(x: -2, y: 6)
        legL.zPosition = 9

        let legR = SKSpriteNode(texture: legL.texture, size: legL.size)
        legR.position = CGPoint(x: 14, y: 6)
        legR.zPosition = 9

        let bootL = SKSpriteNode(
            texture: TextureFactory.softRect(color: Theme.boots, size: CGSize(width: 14, height: 12), corner: 3, key: "rider-boot"),
            size: CGSize(width: 12, height: 10)
        )
        bootL.position = CGPoint(x: -2, y: -8)
        let bootR = SKSpriteNode(texture: bootL.texture, size: bootL.size)
        bootR.position = CGPoint(x: 14, y: -8)

        addChild(legL)
        addChild(legR)
        addChild(bootL)
        addChild(bootR)
        addChild(torso)
        addChild(head)
        name = "rider"
        zPosition = 12
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
