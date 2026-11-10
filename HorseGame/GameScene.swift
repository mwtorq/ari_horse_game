import SpriteKit

/// Minimal placeholder scene. Game systems (ride, care, show, race, quests) are not implemented yet.
final class GameScene: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = SKColor(red: 0.36, green: 0.55, blue: 0.34, alpha: 1)

        let title = SKLabelNode(text: "Horse Game")
        title.fontName = "AvenirNext-Bold"
        title.fontSize = 40
        title.fontColor = .white
        title.position = CGPoint(x: size.width / 2, y: size.height / 2 + 24)
        addChild(title)

        let subtitle = SKLabelNode(text: "Scaffold — systems coming later")
        subtitle.fontName = "AvenirNext-Regular"
        subtitle.fontSize = 16
        subtitle.fontColor = SKColor(white: 1, alpha: 0.85)
        subtitle.position = CGPoint(x: size.width / 2, y: size.height / 2 - 24)
        addChild(subtitle)
    }

    override func didChangeSize(_ oldSize: CGSize) {
        enumerateChildNodes(withName: "//*") { node, _ in
            guard let label = node as? SKLabelNode else { return }
            if label.text == "Horse Game" {
                label.position = CGPoint(x: size.width / 2, y: size.height / 2 + 24)
            } else {
                label.position = CGPoint(x: size.width / 2, y: size.height / 2 - 24)
            }
        }
    }
}
