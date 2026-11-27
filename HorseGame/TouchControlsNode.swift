import SpriteKit

/// On-screen ride controls with fluid stick feel: deadzone curve, smoothing, spring return.
final class TouchControlsNode: SKNode {
    private let stickBase: SKShapeNode
    private let stickKnob: SKShapeNode
    private let stickGlow: SKShapeNode
    private let gaitUp: SKLabelNode
    private let gaitDown: SKLabelNode
    private let dressageButton: SKLabelNode
    private let jumpButton: SKLabelNode

    private var stickTouch: UITouch?
    private var rawSteer: CGFloat = 0
    private var rawDepth: CGFloat = 0
    private var smoothSteer: CGFloat = 0
    private var smoothDepth: CGFloat = 0

    /// Smoothed stick axes after response curve + low-pass (use these for gameplay).
    private(set) var steer: CGFloat = 0
    private(set) var depth: CGFloat = 0
    private(set) var gaitDeltaQueued: Int = 0
    private(set) var jumpQueued: Bool = false
    private(set) var dressageQueued: Bool = false

    override init() {
        stickBase = SKShapeNode(circleOfRadius: 52)
        stickBase.fillColor = Theme.hudPanel
        stickBase.strokeColor = Theme.accent.withAlphaComponent(0.40)
        stickBase.lineWidth = 2.5
        stickBase.alpha = 0.92
        stickBase.glowWidth = 0

        stickGlow = SKShapeNode(circleOfRadius: 50)
        stickGlow.fillColor = Theme.accent.withAlphaComponent(0.08)
        stickGlow.strokeColor = .clear
        stickGlow.alpha = 0

        stickKnob = SKShapeNode(circleOfRadius: 24)
        stickKnob.fillColor = Theme.accent.withAlphaComponent(0.88)
        stickKnob.strokeColor = Theme.barnTrim.withAlphaComponent(0.55)
        stickKnob.lineWidth = 1.5

        gaitUp = Self.makeButton(title: "▲ Gait")
        gaitDown = Self.makeButton(title: "▼ Gait")
        dressageButton = Self.makeButton(title: "Dress.")
        jumpButton = Self.makeButton(title: "Jump")

        super.init()
        zPosition = 1000
        name = "controls"

        addChild(stickBase)
        stickBase.addChild(stickGlow)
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
        let bg = SKShapeNode(rectOf: CGSize(width: 100, height: 46), cornerRadius: 14)
        bg.fillColor = Theme.hudPanel
        bg.strokeColor = Theme.accent.withAlphaComponent(0.35)
        bg.lineWidth = 1.5
        bg.zPosition = -1
        bg.name = "bg"
        label.addChild(bg)
        return label
    }

    func layout(in size: CGSize) {
        let margin: CGFloat = 28
        stickBase.position = CGPoint(x: 76 + margin, y: 76 + margin)
        jumpButton.position = CGPoint(x: size.width - 76 - margin, y: 76 + margin)
        dressageButton.position = CGPoint(x: size.width - 76 - margin, y: 146 + margin)
        gaitUp.position = CGPoint(x: size.width - 76 - margin, y: 208 + margin)
        gaitDown.position = CGPoint(x: size.width - 76 - margin, y: 270 + margin)
    }

    /// Call every frame for spring return + input smoothing.
    func update(deltaTime: CGFloat) {
        let dt = max(0.001, min(0.05, deltaTime))
        // Spring knob toward rest when released
        if stickTouch == nil {
            rawSteer *= max(0, 1 - 14 * dt)
            rawDepth *= max(0, 1 - 14 * dt)
            if abs(rawSteer) < 0.01 { rawSteer = 0 }
            if abs(rawDepth) < 0.01 { rawDepth = 0 }
            stickKnob.position = CGPoint(x: rawSteer * 42, y: rawDepth * 42)
        }
        let targetSteer = Self.responseCurve(rawSteer)
        let targetDepth = Self.responseCurve(rawDepth)
        // Low-pass for fluid feel (~12 Hz)
        let alpha = 1 - exp(-12 * dt)
        smoothSteer += (targetSteer - smoothSteer) * alpha
        smoothDepth += (targetDepth - smoothDepth) * alpha
        steer = smoothSteer
        depth = smoothDepth
        // Soft glow while engaged
        let engaged = hypot(rawSteer, rawDepth)
        stickGlow.alpha = min(0.55, engaged * 0.6)
    }

    /// Ease-in response: fine control near center, full throw at edge.
    private static func responseCurve(_ v: CGFloat) -> CGFloat {
        let dead: CGFloat = 0.07
        let sign: CGFloat = v >= 0 ? 1 : -1
        let a = abs(v)
        if a < dead { return 0 }
        let t = (a - dead) / (1 - dead)
        // Smoothstep then slight ease
        let s = t * t * (3 - 2 * t)
        return sign * s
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

    private func pulseButton(_ node: SKNode) {
        node.removeAction(forKey: "pulse")
        node.run(.sequence([
            .group([
                .scale(to: 1.08, duration: 0.06),
                .run { [weak node] in
                    if let bg = node?.childNode(withName: "bg") as? SKShapeNode {
                        bg.fillColor = Theme.accent.withAlphaComponent(0.22)
                    }
                }
            ]),
            .group([
                .scale(to: 1.0, duration: 0.12),
                .run { [weak node] in
                    if let bg = node?.childNode(withName: "bg") as? SKShapeNode {
                        bg.fillColor = Theme.hudPanel
                    }
                }
            ])
        ]), withKey: "pulse")
    }

    func begin(_ touch: UITouch, in scene: SKScene) {
        let local = convert(touch.location(in: scene), from: scene)

        if hypot(local.x - stickBase.position.x, local.y - stickBase.position.y) <= 64 {
            stickTouch = touch
            updateStick(local: local)
            return
        }
        if hypot(local.x - gaitUp.position.x, local.y - gaitUp.position.y) <= 44 {
            gaitDeltaQueued += 1
            pulseButton(gaitUp)
            return
        }
        if hypot(local.x - gaitDown.position.x, local.y - gaitDown.position.y) <= 44 {
            gaitDeltaQueued -= 1
            pulseButton(gaitDown)
            return
        }
        if hypot(local.x - dressageButton.position.x, local.y - dressageButton.position.y) <= 44 {
            dressageQueued = true
            pulseButton(dressageButton)
            return
        }
        if hypot(local.x - jumpButton.position.x, local.y - jumpButton.position.y) <= 44 {
            jumpQueued = true
            pulseButton(jumpButton)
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
        // raw axes spring back in update(deltaTime:)
    }

    private func updateStick(local: CGPoint) {
        var dx = local.x - stickBase.position.x
        var dy = local.y - stickBase.position.y
        let maxR: CGFloat = 42
        let len = hypot(dx, dy)
        if len > maxR {
            dx = dx / len * maxR
            dy = dy / len * maxR
        }
        stickKnob.position = CGPoint(x: dx, y: dy)
        rawSteer = max(-1, min(1, dx / maxR))
        rawDepth = max(-1, min(1, dy / maxR))
    }
}
