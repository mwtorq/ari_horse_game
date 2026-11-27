import SpriteKit

/// Native SpriteKit pasture ride — camera follow, gaits, touch controls, Metal-backed rendering.
final class GameScene: SKScene {
    private let profile: PlayerProfile
    private var horse: HorseNode!
    private var rider: RiderNode!
    private var cameraNode: SKCameraNode!
    private var controls: TouchControlsNode!
    private var hud: HUDNode!
    private var lastUpdate: TimeInterval = 0
    private var jumpVelocity: CGFloat = 0
    private var groundY: CGFloat = 360

    init(size: CGSize, profile: PlayerProfile) {
        self.profile = profile
        super.init(size: size)
        scaleMode = .resizeFill
        backgroundColor = Theme.skyBottom
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func didMove(to view: SKView) {
        guard cameraNode == nil else { return }

        PastureWorld.build(into: self, farmName: profile.farmName)

        horse = HorseNode(coat: profile.coat)
        horse.position = CGPoint(x: PastureWorld.worldSize.width * 0.42, y: groundY)
        horse.zPosition = 50
        addChild(horse)

        rider = RiderNode(profile: profile)
        rider.position = CGPoint(x: 8, y: 18)
        horse.addChild(rider)

        cameraNode = SKCameraNode()
        camera = cameraNode
        addChild(cameraNode)
        cameraNode.position = horse.position

        controls = TouchControlsNode()
        cameraNode.addChild(controls)

        hud = HUDNode()
        cameraNode.addChild(hud)
        hud.refresh(profile: profile, gait: horse.gait)

        if let view {
            applyPerformanceSettings(to: view)
        }
        layoutOverlays()
    }

    override func didChangeSize(_ oldSize: CGSize) {
        layoutOverlays()
    }

    func applyPerformanceSettings(to view: SKView) {
        view.ignoresSiblingOrder = true
        view.shouldCullNonVisibleNodes = true
        view.preferredFramesPerSecond = 60
        view.showsFPS = false
        view.showsNodeCount = false
        view.isAsynchronous = true
    }

    private func layoutOverlays() {
        guard controls != nil, hud != nil else { return }
        let halfW = size.width / 2
        let halfH = size.height / 2
        controls.position = CGPoint(x: -halfW, y: -halfH)
        controls.layout(in: size)
        hud.layout(in: CGSize(width: 280, height: 80))
        hud.position = CGPoint(x: -halfW + 24, y: halfH - 56)
    }

    override func update(_ currentTime: TimeInterval) {
        let dt: CGFloat
        if lastUpdate == 0 {
            dt = 1.0 / 60.0
        } else {
            dt = CGFloat(min(1.0 / 20.0, currentTime - lastUpdate))
        }
        lastUpdate = currentTime

        let gaitStep = controls.consumeGaitDelta()
        if gaitStep != 0 {
            horse.setGait(horse.gait.stepped(by: gaitStep))
            hud.refresh(profile: profile, gait: horse.gait)
        }

        let steer = controls.steer
        let depth = controls.depth
        if abs(steer) > 0.12 {
            horse.heading = steer >= 0 ? 1 : -1
        }

        let speed = horse.gait.speed
        if speed > 0 {
            let forward: CGFloat = abs(steer) < 0.12 ? 1 : 0.45
            horse.position.x += horse.heading * speed * dt * forward
            horse.position.x += steer * speed * dt * 0.85
            groundY += depth * speed * dt * 0.55
        }

        if controls.consumeJump(), abs(jumpVelocity) < 1 {
            jumpVelocity = 280
        }
        var airY = horse.position.y - groundY
        if jumpVelocity != 0 || airY > 0 {
            jumpVelocity -= 650 * dt
            airY += jumpVelocity * dt
            if airY <= 0 {
                airY = 0
                jumpVelocity = 0
            }
        }

        let margin: CGFloat = 110
        horse.position.x = max(margin, min(PastureWorld.worldSize.width - margin, horse.position.x))
        groundY = max(160, min(PastureWorld.worldSize.height * 0.55, groundY))
        horse.position.y = groundY + airY

        horse.update(deltaTime: dt)

        let target = horse.position
        let cam = cameraNode.position
        let lerp = min(1, 7 * dt)
        cameraNode.position = CGPoint(
            x: cam.x + (target.x - cam.x) * lerp,
            y: cam.y + (target.y - cam.y) * lerp
        )
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { controls.begin(t, in: self) }
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { controls.move(t, in: self) }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { controls.end(t) }
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { controls.end(t) }
    }
}
