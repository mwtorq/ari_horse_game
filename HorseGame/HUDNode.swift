import SpriteKit

final class HUDNode: SKNode {
    private let gaitLabel: SKLabelNode
    private let namesLabel: SKLabelNode
    private let statsLabel: SKLabelNode

    override init() {
        gaitLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        namesLabel = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        statsLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")
        super.init()
        zPosition = 900
        name = "hud"

        for label in [gaitLabel, namesLabel, statsLabel] {
            label.fontColor = Theme.hudInk
            label.horizontalAlignmentMode = .left
            label.verticalAlignmentMode = .center
            addChild(label)
        }
        gaitLabel.fontSize = 18
        namesLabel.fontSize = 14
        statsLabel.fontSize = 13

        let panel = SKShapeNode(rectOf: CGSize(width: 260, height: 78), cornerRadius: 14)
        panel.fillColor = Theme.hudPanel
        panel.strokeColor = Theme.accent.withAlphaComponent(0.25)
        panel.lineWidth = 1
        panel.zPosition = -1
        panel.position = CGPoint(x: 120, y: 0)
        addChild(panel)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func layout(in size: CGSize) {
        _ = size
        gaitLabel.position = CGPoint(x: 12, y: 18)
        namesLabel.position = CGPoint(x: 12, y: 0)
        statsLabel.position = CGPoint(x: 12, y: -18)
    }

    func refresh(profile: PlayerProfile, gait: Gait) {
        gaitLabel.text = gait.label
        namesLabel.text = "\(profile.playerName) · \(profile.horseName)"
        statsLabel.text = "\(profile.farmName) · \(profile.coins) coins · \(profile.xp) XP"
    }
}
