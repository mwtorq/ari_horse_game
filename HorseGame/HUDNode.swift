import SpriteKit

final class HUDNode: SKNode {
    private let gaitLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private let namesLabel = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
    private let statsLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")
    private let clockLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")

    override init() {
        super.init()
        zPosition = 900
        name = "hud"
        for label in [gaitLabel, namesLabel, statsLabel, clockLabel] {
            label.fontColor = Theme.hudInk
            label.horizontalAlignmentMode = .left
            label.verticalAlignmentMode = .center
            addChild(label)
        }
        gaitLabel.fontSize = 17
        namesLabel.fontSize = 13
        statsLabel.fontSize = 12
        clockLabel.fontSize = 12

        let panel = SKShapeNode(rectOf: CGSize(width: 300, height: 92), cornerRadius: 16)
        panel.fillColor = Theme.hudPanel
        panel.strokeColor = Theme.accent.withAlphaComponent(0.28)
        panel.lineWidth = 1.25
        panel.zPosition = -1
        panel.position = CGPoint(x: 140, y: -4)
        addChild(panel)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func layout(in size: CGSize) {
        _ = size
        gaitLabel.position = CGPoint(x: 12, y: 28)
        namesLabel.position = CGPoint(x: 12, y: 8)
        statsLabel.position = CGPoint(x: 12, y: -12)
        clockLabel.position = CGPoint(x: 12, y: -30)
    }

    func refresh(profile: PlayerProfile, gait: Gait, clock: String, needs: String, level: Int = 1, xpToNext: Int = 100) {
        gaitLabel.text = gait.label
        namesLabel.text = "\(profile.playerName) · \(profile.horseName)"
        let xpNeed = max(1, xpToNext)
        let pct = min(99, (profile.xp * 100) / xpNeed)
        statsLabel.text = "\(profile.farmName) · Lv\(level) \(pct)% · \(profile.coins)c · \(needs)"
        clockLabel.text = clock
    }
}
