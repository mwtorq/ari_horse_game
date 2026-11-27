import SpriteKit

/// Side-view Morgan assembled from soft rounded sprites (Barbie proportions: slender, arched neck).
final class HorseNode: SKNode {
    private let body: SKSpriteNode
    private let neck: SKSpriteNode
    private let head: SKSpriteNode
    private let mane: SKSpriteNode
    private let tail: SKSpriteNode
    private let legs: [SKSpriteNode]
    private var phase: CGFloat = 0
    private(set) var gait: Gait = .halt
    var heading: CGFloat = 1 // +1 right, -1 left
    private let coat: MorganCoat

    init(coat: MorganCoat) {
        self.coat = coat
        let colors = Theme.horseCoat(coat)
        let bodyTex = TextureFactory.softRect(color: colors.body, size: CGSize(width: 96, height: 44), corner: 18, key: "horse-body-\(coat.rawValue)")
        body = SKSpriteNode(texture: bodyTex, size: CGSize(width: 96, height: 44))
        body.zPosition = 2

        let neckTex = TextureFactory.softRect(color: colors.body, size: CGSize(width: 28, height: 46), corner: 12, key: "horse-neck-\(coat.rawValue)")
        neck = SKSpriteNode(texture: neckTex, size: CGSize(width: 26, height: 42))
        neck.position = CGPoint(x: 38, y: 28)
        neck.zRotation = -0.35
        neck.zPosition = 3

        let headTex = TextureFactory.softRect(color: colors.body, size: CGSize(width: 36, height: 22), corner: 10, key: "horse-head-\(coat.rawValue)")
        head = SKSpriteNode(texture: headTex, size: CGSize(width: 34, height: 20))
        head.position = CGPoint(x: 58, y: 46)
        head.zPosition = 4

        let eye = SKSpriteNode(texture: TextureFactory.circle(color: .black, diameter: 8, key: "horse-eye"), size: CGSize(width: 5, height: 5))
        eye.position = CGPoint(x: 8, y: 2)
        head.addChild(eye)

        let maneTex = TextureFactory.softRect(color: colors.mane, size: CGSize(width: 18, height: 50), corner: 8, key: "horse-mane-\(coat.rawValue)")
        mane = SKSpriteNode(texture: maneTex, size: CGSize(width: 14, height: 44))
        mane.position = CGPoint(x: 30, y: 34)
        mane.zPosition = 1

        let tailTex = TextureFactory.softRect(color: colors.mane, size: CGSize(width: 16, height: 56), corner: 8, key: "horse-tail-\(coat.rawValue)")
        tail = SKSpriteNode(texture: tailTex, size: CGSize(width: 14, height: 50))
        tail.position = CGPoint(x: -48, y: 8)
        tail.zRotation = 0.25
        tail.zPosition = 1

        var builtLegs: [SKSpriteNode] = []
        let legTex = TextureFactory.softRect(color: colors.body, size: CGSize(width: 12, height: 40), corner: 5, key: "horse-leg-\(coat.rawValue)")
        let hoofTex = TextureFactory.softRect(
            color: colors.socks ? SKColor(white: 0.92, alpha: 1) : SKColor(white: 0.12, alpha: 1),
            size: CGSize(width: 14, height: 10),
            corner: 3,
            key: "horse-hoof-\(coat.rawValue)"
        )
        let xs: [CGFloat] = [-28, -10, 14, 32]
        for x in xs {
            let leg = SKSpriteNode(texture: legTex, size: CGSize(width: 10, height: 36))
            leg.anchorPoint = CGPoint(x: 0.5, y: 1)
            leg.position = CGPoint(x: x, y: -8)
            leg.zPosition = 0
            let hoof = SKSpriteNode(texture: hoofTex, size: CGSize(width: 12, height: 8))
            hoof.position = CGPoint(x: 0, y: -34)
            leg.addChild(hoof)
            builtLegs.append(leg)
        }
        legs = builtLegs

        super.init()
        addChild(body)
        addChild(neck)
        addChild(head)
        addChild(mane)
        addChild(tail)
        legs.forEach { addChild($0) }
        name = "horse"
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func setGait(_ next: Gait) {
        gait = next
    }

    func update(deltaTime: CGFloat) {
        xScale = heading >= 0 ? 1 : -1
        let hz = gait.strideHz
        if hz > 0 {
            phase += deltaTime * hz * (.pi * 2)
            let amp: CGFloat = gait == .gallop ? 0.45 : gait == .canter ? 0.35 : 0.28
            // Diagonal pairs for walk/trot; clustered for canter/gallop feel.
            for (i, leg) in legs.enumerated() {
                let offset: CGFloat
                switch gait {
                case .halt:
                    offset = 0
                case .walk, .trot:
                    offset = (i == 0 || i == 3) ? 0 : .pi
                case .canter, .gallop:
                    offset = CGFloat(i) * 0.55
                }
                leg.zRotation = sin(phase + offset) * amp
            }
            let bob = sin(phase * 0.5) * (gait == .gallop ? 3.5 : 2.0)
            body.position.y = bob
            mane.zRotation = sin(phase * 0.7) * 0.12
            tail.zRotation = 0.25 + sin(phase * 0.9) * 0.18
        } else {
            for leg in legs { leg.zRotation = 0 }
            body.position.y = 0
        }
    }
}
