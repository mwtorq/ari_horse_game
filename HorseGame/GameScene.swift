import SpriteKit

/// Minimal placeholder scene. Game systems (ride, care, show, race, quests) are not implemented yet.
final class GameScene: SKScene {
    private let titleName = "titleLabel"
    private let subtitleName = "subtitleLabel"

    override func didMove(to view: SKView) {
        backgroundColor = SKColor(red: 0.36, green: 0.55, blue: 0.34, alpha: 1)

        let title = SKLabelNode(text: "Horse Game")
        title.name = titleName
        title.fontName = "AvenirNext-Bold"
        title.fontSize = 40
        title.fontColor = .white
        title.position = CGPoint(x: size.width / 2, y: size.height / 2 + 24)
        addChild(title)

        let subtitle = SKLabelNode(text: "Scaffold — systems coming later")
        subtitle.name = subtitleName
        subtitle.fontName = "AvenirNext-Regular"
        subtitle.fontSize = 16
        subtitle.fontColor = SKColor(white: 1, alpha: 0.85)
        subtitle.position = CGPoint(x: size.width / 2, y: size.height / 2 - 24)
        addChild(subtitle)
    }

    override func didChangeSize(_ oldSize: CGSize) {
        childNode(withName: titleName)?.position = CGPoint(x: size.width / 2, y: size.height / 2 + 24)
        childNode(withName: subtitleName)?.position = CGPoint(x: size.width / 2, y: size.height / 2 - 24)
    }
}
