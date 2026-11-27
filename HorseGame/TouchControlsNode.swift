import SpriteKit

/// On-screen ride controls: left stick steers / depth, right pad steps gait / jump.
final class TouchControlsNode: SKNode {
    private let stickBase: SKShapeNode
    private let stickKnob: SKShapeNode
    private let gaitUp: SKLabelNode
    private let gaitDown: SKLabelNode
    private let dressageButton: SKLabelNode
    private let jumpButton: SKLabelNode

    private var stickTouch: UITouch?

    private(set) var steer: CGFloat = 0
    private(set) var depth: CGFloat = 0
    private(set) var gaitDeltaQueued: Int = 0
    private(set) var jumpQueued: Bool = false
    private(set) var dressageQueued: Bool = false

    override init() {
        stickBase = SKShapeNode(circleOfRadius: 48)
        stickBase.fillColor = Theme.hudPanel
        stickBase.strokeColor = Theme.accent.withAlphaComponent(0.35)
        stickBase.lineWidth = 2
        stickBase.alpha = 0.9

        stickKnob = SKShapeNode(circleOfRadius: 22)
        stickKnob.fillColor = Theme.accent.withAlphaComponent(0.85)
        stickKnob.strokeColor = .clear

        gaitUp = Self.makeButton(title: "▲ Gait")
        gaitDown = Self.makeButton(title: "▼ Gait")
        dressageButton = Self.makeButton(title: "Dress.")
        jumpButton = Self.makeButton(title: "Jump")

        super.init()
        zPosition = 1000
        name = "controls"

        addChild(stickBase)
        stickBase.addChild(stickKnob)
        stickKnob.position = .zero
        addChild(gaitUp)
        addChild(gaitDown)
        addChild(dressageButton)
        addChild(jumpButton)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private static func makeButton(title: String) -> SKLabelNode {
        let label = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        label.text = title
        label.fontSize = 15
        label.fontColor = Theme.hudInk
        label.verticalAlignmentMode = .center
        label.horizontalAlignmentMode = .center
        let bg = SKShapeNode(rectOf: CGSize(width: 96, height: 44), cornerRadius: 12)
        bg.fillColor = Theme.hudPanel
        bg.strokeColor = Theme.accent.withAlphaComponent(0.3)
        bg.lineWidth = 1.5
        bg.zPosition = -1
        label.addChild(bg)
        return label
    }

    func layout(in size: CGSize) {
        let margin: CGFloat = 28
        stickBase.position = CGPoint(x: 72 + margin, y: 72 + margin)
        jumpButton.position = CGPoint(x: size.width - 72 - margin, y: 72 + margin)
        dressageButton.position = CGPoint(x: size.width - 72 - margin, y: 140 + margin)
        gaitUp.position = CGPoint(x: size.width - 72 - margin, y: 200 + margin)
        gaitDown.position = CGPoint(x: size.width - 72 - margin, y: 260 + margin)
    }

    func consumeGaitDelta() -> Int {
        let v = gaitDeltaQueued
        gaitDeltaQueued = 0
        return v
    }

    func consumeJump() -> Bool {
        let v = jumpQueued
        jumpQueued = false
        return v
    }

    func consumeDressage() -> Bool {
        let v = dressageQueued
        dressageQueued = false
        return v
    }

    func begin(_ touch: UITouch, in scene: SKScene) {
        let local = convert(touch.location(in: scene), from: scene)

        if hypot(local.x - stickBase.position.x, local.y - stickBase.position.y) <= 56 {
            stickTouch = touch
            updateStick(local: local)
            return
        }
        if hypot(local.x - gaitUp.position.x, local.y - gaitUp.position.y) <= 40 {
            gaitDeltaQueued += 1
            return
        }
        if hypot(local.x - gaitDown.position.x, local.y - gaitDown.position.y) <= 40 {
            gaitDeltaQueued -= 1
            return
        }
        if hypot(local.x - dressageButton.position.x, local.y - dressageButton.position.y) <= 40 {
            dressageQueued = true
            return
        }
        if hypot(local.x - jumpButton.position.x, local.y - jumpButton.position.y) <= 40 {
            jumpQueued = true
        }
    }

    func move(_ touch: UITouch, in scene: SKScene) {
        guard stickTouch === touch else { return }
        let local = convert(touch.location(in: scene), from: scene)
        updateStick(local: local)
    }

    func end(_ touch: UITouch) {
        guard stickTouch === touch else { return }
        stickTouch = nil
        steer = 0
        depth = 0
        stickKnob.position = .zero
    }

    private func updateStick(local: CGPoint) {
        var dx = local.x - stickBase.position.x
        var dy = local.y - stickBase.position.y
        let maxR: CGFloat = 40
        let len = hypot(dx, dy)
        if len > maxR {
            dx = dx / len * maxR
            dy = dy / len * maxR
        }
        stickKnob.position = CGPoint(x: dx, y: dy)
        steer = max(-1, min(1, dx / maxR))
        depth = max(-1, min(1, dy / maxR))
    }
}
