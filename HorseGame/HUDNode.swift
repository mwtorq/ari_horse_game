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

        // Soft drop shadow under HUD plate
        let shadow = SKShapeNode(rectOf: CGSize(width: 320, height: 108), cornerRadius: 17)
        shadow.fillColor = SKColor(red: 0.08, green: 0.12, blue: 0.10, alpha: 0.30)
        shadow.strokeColor = .clear
        shadow.zPosition = -2
        shadow.position = CGPoint(x: 148, y: -10)
        addChild(shadow)
        let panel = SKShapeNode(rectOf: CGSize(width: 310, height: 98), cornerRadius: 14)
        panel.fillColor = Theme.hudPanel
        panel.strokeColor = Theme.barnTrim.withAlphaComponent(0.68)
        panel.lineWidth = 1.7
        panel.zPosition = -1
        panel.position = CGPoint(x: 144, y: -4)
        addChild(panel)
        // Soft cream highlight lip (Horse Tales HUD plate)
        let lip = SKShapeNode(rectOf: CGSize(width: 288, height: 2.8), cornerRadius: 1)
        lip.fillColor = Theme.barnTrim.withAlphaComponent(0.55)
        lip.strokeColor = .clear
        lip.zPosition = -0.5
        lip.position = CGPoint(x: 144, y: 41)
        addChild(lip)
        // Soft inner wash + faint sage edge
        let wash = SKShapeNode(rectOf: CGSize(width: 294, height: 80), cornerRadius: 11)
        wash.fillColor = SKColor(red: 1.0, green: 0.98, blue: 0.92, alpha: 0.13)
        wash.strokeColor = .clear
        wash.zPosition = -0.8
        wash.position = CGPoint(x: 144, y: -2)
        addChild(wash)
        let edge = SKShapeNode(rectOf: CGSize(width: 4, height: 72), cornerRadius: 2)
        edge.fillColor = Theme.accent.withAlphaComponent(0.22)
        edge.strokeColor = .clear
        edge.zPosition = -0.6
        edge.position = CGPoint(x: 8, y: -2)
        addChild(edge)
        // Soft accent pip (ranch emerald cue) + warm halo
        let pipHalo = SKShapeNode(circleOfRadius: 6.5)
        pipHalo.fillColor = Theme.accent.withAlphaComponent(0.18)
        pipHalo.strokeColor = .clear
        pipHalo.zPosition = -0.2
        pipHalo.position = CGPoint(x: 18, y: 40)
        addChild(pipHalo)
        let pip = SKShapeNode(circleOfRadius: 3.8)
        pip.fillColor = Theme.accent.withAlphaComponent(0.78)
        pip.strokeColor = Theme.barnTrim.withAlphaComponent(0.35)
        pip.lineWidth = 0.8
        pip.zPosition = 0
        pip.position = CGPoint(x: 18, y: 40)
        addChild(pip)
        let pipSpeck = SKShapeNode(circleOfRadius: 1.2)
        pipSpeck.fillColor = SKColor.white.withAlphaComponent(0.35)
        pipSpeck.strokeColor = .clear
        pipSpeck.zPosition = 1
        pipSpeck.position = CGPoint(x: 16.5, y: 41.5)
        addChild(pipSpeck)
        // Soft bottom hairline under plate
        let foot = SKShapeNode(rectOf: CGSize(width: 260, height: 1.4), cornerRadius: 0.7)
        foot.fillColor = Theme.barnTrim.withAlphaComponent(0.22)
        foot.strokeColor = .clear
        foot.zPosition = -0.4
        foot.position = CGPoint(x: 144, y: -48)
        addChild(foot)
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
