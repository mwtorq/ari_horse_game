import SpriteKit

/// Fluid ride controls: deadzone curve, low-pass, spring return, hold-to-repeat gaits.
final class TouchControlsNode: SKNode {
    private let stickBase: SKShapeNode
    private let stickKnob: SKShapeNode
    private let stickGlow: SKShapeNode
    private let gaitUp: SKLabelNode
    private let gaitDown: SKLabelNode
    private let dressageButton: SKLabelNode
    private let jumpButton: SKLabelNode

    private var stickTouch: UITouch?
    private var holdTouch: UITouch?
    private var holdMode: HoldMode = .none
    private var holdElapsed: CGFloat = 0
    private var holdRepeatAccum: CGFloat = 0

    private var rawSteer: CGFloat = 0
    private var rawDepth: CGFloat = 0
    private var smoothSteer: CGFloat = 0
    private var smoothDepth: CGFloat = 0

    private(set) var steer: CGFloat = 0
    private(set) var depth: CGFloat = 0
    private(set) var gaitDeltaQueued: Int = 0
    private(set) var jumpQueued: Bool = false
    private(set) var dressageQueued: Bool = false

    private enum HoldMode { case none, gaitUp, gaitDown }

    override init() {
        stickBase = SKShapeNode(circleOfRadius: 58)
        stickBase.fillColor = Theme.hudPanel.withAlphaComponent(0.96)
        stickBase.strokeColor = Theme.barnTrim.withAlphaComponent(0.68)
        stickBase.lineWidth = 2.7
        stickBase.alpha = 0.98

        stickGlow = SKShapeNode(circleOfRadius: 56)
        stickGlow.fillColor = Theme.accent.withAlphaComponent(0.20)
        stickGlow.strokeColor = .clear
        stickGlow.alpha = 0

        stickKnob = SKShapeNode(circleOfRadius: 27)
        stickKnob.fillColor = Theme.accent.withAlphaComponent(0.97)
        stickKnob.strokeColor = Theme.barnTrim.withAlphaComponent(0.78)
        stickKnob.lineWidth = 2.0

        gaitUp = Self.makeButton(title: "▲ Gait")
        gaitDown = Self.makeButton(title: "▼ Gait")
        dressageButton = Self.makeButton(title: "Dress.")
        jumpButton = Self.makeButton(title: "Jump")

        super.init()
        zPosition = 1000
        name = "controls"

        addChild(stickBase)
        // Soft outer shade under stick
        let stickShade = SKShapeNode(circleOfRadius: 60)
        stickShade.fillColor = SKColor(red: 0.08, green: 0.12, blue: 0.10, alpha: 0.20)
        stickShade.strokeColor = .clear
        stickShade.zPosition = -1.5
        stickShade.position = CGPoint(x: 2, y: -3)
        stickBase.addChild(stickShade)
        // Soft inner deadzone ring
        let ring = SKShapeNode(circleOfRadius: 18)
        ring.strokeColor = Theme.barnTrim.withAlphaComponent(0.34)
        ring.fillColor = .clear
        ring.lineWidth = 1.35
        ring.zPosition = -0.5
        stickBase.addChild(ring)
        let ringInner = SKShapeNode(circleOfRadius: 10)
        ringInner.strokeColor = Theme.accent.withAlphaComponent(0.18)
        ringInner.fillColor = .clear
        ringInner.lineWidth = 1.0
        ringInner.zPosition = -0.4
        stickBase.addChild(ringInner)
        stickBase.addChild(stickGlow)
        stickBase.addChild(stickKnob)
        stickKnob.position = .zero
        // Soft knob specular pip + warm lip
        let knobLip = SKShapeNode(circleOfRadius: 7.5)
        knobLip.fillColor = SKColor.white.withAlphaComponent(0.28)
        knobLip.strokeColor = .clear
        knobLip.position = CGPoint(x: -6, y: 8)
        stickKnob.addChild(knobLip)
        let knobWarm = SKShapeNode(circleOfRadius: 4)
        knobWarm.fillColor = SKColor(red: 1.0, green: 0.92, blue: 0.70, alpha: 0.18)
        knobWarm.strokeColor = .clear
        knobWarm.position = CGPoint(x: 4, y: -6)
        stickKnob.addChild(knobWarm)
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
        let shadow = SKShapeNode(rectOf: CGSize(width: 116, height: 54), cornerRadius: 14)
        shadow.fillColor = SKColor(red: 0.08, green: 0.12, blue: 0.10, alpha: 0.22)
        shadow.strokeColor = .clear
        shadow.zPosition = -2
        shadow.position = CGPoint(x: 1.5, y: -2.5)
        label.addChild(shadow)
        let bg = SKShapeNode(rectOf: CGSize(width: 110, height: 48), cornerRadius: 12)
        bg.fillColor = Theme.hudPanel.withAlphaComponent(0.97)
        bg.strokeColor = Theme.barnTrim.withAlphaComponent(0.60)
        bg.lineWidth = 1.75
        bg.zPosition = -1
        bg.name = "bg"
        label.addChild(bg)
        let lip = SKShapeNode(rectOf: CGSize(width: 94, height: 2.0), cornerRadius: 1)
        lip.fillColor = Theme.barnTrim.withAlphaComponent(0.40)
        lip.strokeColor = .clear
        lip.zPosition = -0.5
        lip.position = CGPoint(x: 0, y: 18)
        label.addChild(lip)
        let wash = SKShapeNode(rectOf: CGSize(width: 98, height: 36), cornerRadius: 9)
        wash.fillColor = SKColor(red: 1.0, green: 0.98, blue: 0.92, alpha: 0.11)
        wash.strokeColor = .clear
        wash.zPosition = -0.7
        label.addChild(wash)
        let accentDot = SKShapeNode(circleOfRadius: 2.2)
        accentDot.fillColor = Theme.accent.withAlphaComponent(0.55)
        accentDot.strokeColor = .clear
        accentDot.zPosition = 0
        accentDot.position = CGPoint(x: -42, y: 14)
        label.addChild(accentDot)
        return label
    }

    func layout(in size: CGSize) {
        let margin: CGFloat = 30
        stickBase.position = CGPoint(x: 80 + margin, y: 80 + margin)
        jumpButton.position = CGPoint(x: size.width - 80 - margin, y: 80 + margin)
        dressageButton.position = CGPoint(x: size.width - 80 - margin, y: 152 + margin)
        gaitUp.position = CGPoint(x: size.width - 80 - margin, y: 216 + margin)
        gaitDown.position = CGPoint(x: size.width - 80 - margin, y: 280 + margin)
    }

    func update(deltaTime: CGFloat) {
        let dt = max(0.001, min(0.05, deltaTime))
        if stickTouch == nil {
            // Slightly softer spring for browser-like glide
            rawSteer *= max(0, 1 - 11 * dt)
            rawDepth *= max(0, 1 - 11 * dt)
            if abs(rawSteer) < 0.008 { rawSteer = 0 }
            if abs(rawDepth) < 0.008 { rawDepth = 0 }
            stickKnob.position = CGPoint(x: rawSteer * 44, y: rawDepth * 44)
        }

        // Hold-to-repeat gaits (after short delay)
        if holdMode != .none {
            holdElapsed += dt
            if holdElapsed > 0.32 {
                holdRepeatAccum += dt
                if holdRepeatAccum >= 0.18 {
                    holdRepeatAccum = 0
                    gaitDeltaQueued += (holdMode == .gaitUp ? 1 : -1)
                    pulseButton(holdMode == .gaitUp ? gaitUp : gaitDown)
                }
            }
        }

        let targetSteer = Self.responseCurve(rawSteer)
        let targetDepth = Self.responseCurve(rawDepth)
        // ~14 Hz low-pass — snappier than before while still fluid
        let alpha = 1 - exp(-14 * dt)
        smoothSteer += (targetSteer - smoothSteer) * alpha
        smoothDepth += (targetDepth - smoothDepth) * alpha
        steer = smoothSteer
        depth = smoothDepth

        let engaged = hypot(rawSteer, rawDepth)
        stickGlow.alpha = min(0.65, engaged * 0.7)
        stickKnob.setScale(0.92 + engaged * 0.12)
    }

    private static func responseCurve(_ v: CGFloat) -> CGFloat {
        let dead: CGFloat = 0.055
        let sign: CGFloat = v >= 0 ? 1 : -1
        let a = abs(v)
        if a < dead { return 0 }
        let t = (a - dead) / (1 - dead)
        // Smootherstep for fine near-center control
        let s = t * t * t * (t * (t * 6 - 15) + 10)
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
                .scale(to: 1.1, duration: 0.05),
                .run { [weak node] in
                    (node?.childNode(withName: "bg") as? SKShapeNode)?.fillColor = Theme.accent.withAlphaComponent(0.26)
                }
            ]),
            .group([
                .scale(to: 1.0, duration: 0.12),
                .run { [weak node] in
                    (node?.childNode(withName: "bg") as? SKShapeNode)?.fillColor = Theme.hudPanel
                }
            ])
        ]), withKey: "pulse")
    }

    func begin(_ touch: UITouch, in scene: SKScene) {
        let local = convert(touch.location(in: scene), from: scene)

        if hypot(local.x - stickBase.position.x, local.y - stickBase.position.y) <= 72 {
            stickTouch = touch
            updateStick(local: local)
            return
        }
        if hypot(local.x - gaitUp.position.x, local.y - gaitUp.position.y) <= 48 {
            gaitDeltaQueued += 1
            holdTouch = touch
            holdMode = .gaitUp
            holdElapsed = 0
            holdRepeatAccum = 0
            pulseButton(gaitUp)
            return
        }
        if hypot(local.x - gaitDown.position.x, local.y - gaitDown.position.y) <= 48 {
            gaitDeltaQueued -= 1
            holdTouch = touch
            holdMode = .gaitDown
            holdElapsed = 0
            holdRepeatAccum = 0
            pulseButton(gaitDown)
            return
        }
        if hypot(local.x - dressageButton.position.x, local.y - dressageButton.position.y) <= 48 {
            dressageQueued = true
            pulseButton(dressageButton)
            return
        }
        if hypot(local.x - jumpButton.position.x, local.y - jumpButton.position.y) <= 48 {
            jumpQueued = true
            pulseButton(jumpButton)
        }
    }

    func move(_ touch: UITouch, in scene: SKScene) {
        if stickTouch === touch {
            updateStick(local: convert(touch.location(in: scene), from: scene))
        }
    }

    func end(_ touch: UITouch) {
        if stickTouch === touch { stickTouch = nil }
        if holdTouch === touch {
            holdTouch = nil
            holdMode = .none
            holdElapsed = 0
            holdRepeatAccum = 0
        }
    }

    private func updateStick(local: CGPoint) {
        var dx = local.x - stickBase.position.x
        var dy = local.y - stickBase.position.y
        let maxR: CGFloat = 44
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
