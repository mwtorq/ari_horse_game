import SpriteKit

/// Full ranch free-roam (B5) with B6 painterly horse/rider + hubs for care/shops/shows/wild/mower/travel.
final class GameScene: SKScene {
    let session: GameSession
    private(set) var horse: HorseNode!
    private var rider: RiderNode!
    private var cameraNode: SKCameraNode!
    private var controls: TouchControlsNode!
    private var hud: HUDNode!
    private var promptLabel: SKLabelNode!
    private var lastUpdate: TimeInterval = 0
    private var jumpVelocity: CGFloat = 0
    private var groundY: CGFloat = 360
    private var wildNodes: [String: HorseNode] = [:]
    private var hubMarkers: [WorldPlace: SKNode] = [:]
    private var nearestPlace: WorldPlace?
    private var nearestWildId: String?
    private var lastPos: CGPoint = .zero
    private var rideMeterAccum: Double = 0
    private var gallopAccum: Double = 0
    private var rideFlush: TimeInterval = 0
    private var showMarkerNodes: [SKNode] = []
    private var lastWeathered: Double = 1
    private var camVelX: CGFloat = 0
    private var camVelY: CGFloat = 0

    init(size: CGSize, session: GameSession) {
        self.session = session
        super.init(size: size)
        scaleMode = .resizeFill
        backgroundColor = Theme.skyBottom
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func didMove(to view: SKView) {
        guard cameraNode == nil else { return }
        applyPerformanceSettings(to: view)

        lastWeathered = session.save.weathered
        RanchWorld.build(
            into: self,
            farmName: session.save.farmName,
            weathered: session.save.weathered,
            lawnHeight: session.save.lawnHeight
        )
        // Night tint overlay
        // Indigo dusk wash (Horse Tales night — not pure navy blackout)
        let night = SKSpriteNode(color: SKColor(red: 0.08, green: 0.10, blue: 0.28, alpha: 1), size: RanchWorld.worldSize)
        night.name = "nightTint"
        night.position = CGPoint(x: RanchWorld.worldSize.width / 2, y: RanchWorld.worldSize.height / 2)
        night.zPosition = 200
        night.alpha = 0
        night.blendMode = .alpha
        addChild(night)
        // Soft starfield (fades in with skyBlend via nightTint sibling)
        let stars = SKNode()
        stars.name = "nightStars"
        stars.zPosition = 199
        stars.alpha = 0
        for i in 0..<28 {
            let radius: CGFloat = (i % 3 == 0) ? 0.6 : ((i % 3 == 1) ? 0.95 : 1.3)
            let s = SKShapeNode(circleOfRadius: radius)
            let alpha: CGFloat = 0.55 + CGFloat(i % 4) * 0.1
            s.fillColor = SKColor(white: 1.0, alpha: alpha)
            s.strokeColor = SKColor.clear
            let px = 0.05 + CGFloat((i * 37) % 90) / 100.0
            let py = 0.58 + CGFloat((i * 19) % 38) / 100.0
            s.position = CGPoint(
                x: RanchWorld.worldSize.width * px,
                y: RanchWorld.worldSize.height * py
            )
            stars.addChild(s)
        }
        addChild(stars)

        let coat = session.save.activeHorse?.coat ?? .bay
        horse = HorseNode(coat: coat)
        horse.position = WorldPlace.pasture.point
        groundY = horse.position.y
        lastPos = horse.position
        horse.zPosition = GraphicsEngine.Depth.actors.rawValue
        addChild(horse)

        rider = RiderNode(look: session.save.look)
        rider.position = CGPoint(x: 8, y: 22)
        horse.addChild(rider)

        for h in session.save.horses where h.wild {
            let node = HorseNode(coat: h.coat)
            node.setScale(0.82)
            node.alpha = 0.96
            node.position = CGPoint(x: h.homeX ?? WorldPlace.wildMeadow.point.x, y: h.homeY ?? WorldPlace.wildMeadow.point.y)
            node.zPosition = GraphicsEngine.Depth.actors.rawValue - 2
            node.name = h.id
            addChild(node)
            wildNodes[h.id] = node
        }

        for place in WorldPlace.allCases {
            let mark = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
            mark.text = place.label
            mark.fontSize = 11
            mark.fontColor = Theme.hudInk
            mark.position = place.point
            mark.position.y += 56
            mark.zPosition = GraphicsEngine.Depth.props.rawValue + 2
            mark.alpha = 0.82
            let plate = SKShapeNode(rectOf: CGSize(width: max(54, CGFloat(place.label.count) * 7.2), height: 18), cornerRadius: 7)
            plate.fillColor = Theme.hudPanel.withAlphaComponent(0.72)
            plate.strokeColor = Theme.barnTrim.withAlphaComponent(0.40)
            plate.lineWidth = 1.0
            plate.zPosition = -1
            mark.addChild(plate)
            addChild(mark)
            hubMarkers[place] = mark
        }

        cameraNode = SKCameraNode()
        camera = cameraNode
        addChild(cameraNode)
        cameraNode.position = horse.position

        // Metal soft key + ambient fill (Horse Tales lighting)
        _ = GraphicsEngine.installLighting(into: self, camera: cameraNode)

        controls = TouchControlsNode()
        cameraNode.addChild(controls)
        hud = HUDNode()
        cameraNode.addChild(hud)

        promptLabel = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        promptLabel.fontSize = 14
        promptLabel.fontColor = Theme.hudInk
        promptLabel.verticalAlignmentMode = .center
        let promptPlate = SKShapeNode(rectOf: CGSize(width: 360, height: 28), cornerRadius: 10)
        promptPlate.name = "promptPlate"
        promptPlate.fillColor = Theme.hudPanel.withAlphaComponent(0.82)
        promptPlate.strokeColor = Theme.barnTrim.withAlphaComponent(0.45)
        promptPlate.lineWidth = 1.1
        promptPlate.zPosition = -1
        promptLabel.addChild(promptPlate)
        cameraNode.addChild(promptLabel)

        refreshHUD()
        layoutOverlays()
    }

    func applyPerformanceSettings(to view: SKView) {
        GraphicsEngine.configureView(view)
    }

    override func didChangeSize(_ oldSize: CGSize) { layoutOverlays() }

    private func layoutOverlays() {
        guard controls != nil, hud != nil else { return }
        let halfW = size.width / 2
        let halfH = size.height / 2
        controls.position = CGPoint(x: -halfW, y: -halfH)
        controls.layout(in: size)
        hud.layout(in: CGSize(width: 300, height: 90))
        hud.position = CGPoint(x: -halfW + 24, y: halfH - 60)
        promptLabel.position = CGPoint(x: 0, y: -halfH + 130)
    }

    private func refreshHUD() {
        let s = session.save
        let gait = horse?.gait ?? .halt
        hud.refresh(
            profile: s.lookProfile,
            gait: gait,
            clock: s.clock.label,
            needs: s.activeHorse.map {
                "H\(Int($0.needs.hunger)) W\(Int($0.needs.thirst)) C\(Int($0.needs.cleanliness)) E\(Int($0.needs.energy)) ♡\(Int($0.needs.happiness))"
            } ?? "",
            level: s.level,
            xpToNext: GameSave.xpForLevel(s.level)
        )
    }

    override func update(_ currentTime: TimeInterval) {
        let dt: CGFloat
        if lastUpdate == 0 { dt = 1.0 / 60.0 }
        else { dt = CGFloat(min(1.0 / 20.0, currentTime - lastUpdate)) }
        lastUpdate = currentTime

        session.mutate { $0.advance(realDelta: TimeInterval(dt)) }

        // Fluid stick: spring return + response curve + low-pass (B9)
        controls.update(deltaTime: dt)

        let gaitStep = controls.consumeGaitDelta()
        if gaitStep != 0 {
            horse.setGait(horse.gait.stepped(by: gaitStep))
            refreshHUD()
        }
        if controls.consumeDressage() {
            // Cycle dressage moves: passage → piaffe → pirouette → passage
            let next: Gait
            switch horse.gait {
            case .passage: next = .piaffe
            case .piaffe: next = .pirouette
            case .pirouette: next = .passage
            default: next = .passage
            }
            horse.setGait(next)
            session.flash(next.label)
            refreshHUD()
        }

        let steer = controls.steer
        let depth = controls.depth
        // Softer heading flip threshold for fluid feel
        if abs(steer) > 0.18 { horse.heading = steer >= 0 ? 1 : -1 }

        var jumped = false
        if session.mounted {
            let energy = session.save.activeHorse?.needs.energy ?? 100
            // Low energy caps gait effectiveness (P06)
            if energy < 15, horse.gait.rawValue > Gait.walk.rawValue {
                horse.setGait(.walk)
            }
            let speedMul: CGFloat = energy < 25 ? 0.55 : energy < 50 ? 0.8 : 1
            let speed = horse.gait.speed * speedMul
            if speed > 0 {
                // Stick magnitude + ease into forward drive (browser-like analog feel)
                let stickMag = min(1, hypot(steer, depth))
                let forwardEase = stickMag * stickMag * (3 - 2 * stickMag)
                let forward: CGFloat = abs(steer) < 0.14 ? (0.50 + 0.50 * forwardEase) : (0.38 + 0.20 * forwardEase)
                horse.position.x += horse.heading * speed * dt * forward
                horse.position.x += steer * speed * dt * 0.95
                groundY += depth * speed * dt * 0.62
            }
            if controls.consumeJump(), abs(jumpVelocity) < 1 {
                jumpVelocity = 340
                jumped = true
                // Soft landing anticipation squash on takeoff
                horse.run(.sequence([
                    .scaleY(to: 0.92, duration: 0.05),
                    .scaleY(to: 1.06, duration: 0.08),
                    .scaleY(to: 1.0, duration: 0.10)
                ]))
                camVelY += 40
            }
            // Dressage: pirouette rotates in place
            if horse.gait == .pirouette {
                horse.zRotation += steer * 1.8 * dt
            } else if abs(horse.zRotation) > 0.01 {
                horse.zRotation *= 0.92
            }
            var airY = horse.position.y - groundY
            if jumpVelocity != 0 || airY > 0 {
                jumpVelocity -= 650 * dt
                airY += jumpVelocity * dt
                if airY <= 0 { airY = 0; jumpVelocity = 0 }
            }
            horse.position.y = groundY + airY
            horse.update(deltaTime: dt)
            rider.syncBob(amount: horse.gait == .halt ? 0 : sin(CGFloat(currentTime) * horse.gait.strideHz * .pi) * 2.2)
            rider.isHidden = false
            childNode(withName: "leadRope")?.removeFromParent()
            // Soft hoof dust + grass kick (match web TrailFx)
            if horse.gait.speed >= Gait.trot.speed, airY < 2,
               Int(currentTime * horse.gait.strideHz * 2) != Int((currentTime - Double(dt)) * horse.gait.strideHz * 2) {
                let kick = CGPoint(x: horse.position.x - horse.heading * 28, y: groundY - 8)
                spawnHoofDust(at: kick)
                if horse.gait.speed >= Gait.canter.speed { spawnGrassKick(at: kick) }
            }

            // Riding drains energy; halt restores a little (P06)
            if Int(currentTime * 4) % 4 == 0 {
                session.mutate { s in
                    if let i = s.horses.firstIndex(where: { $0.id == s.activeHorseId }) {
                        if horse.gait.speed > 0 {
                            s.horses[i].needs.energy = max(0, s.horses[i].needs.energy - Double(dt) * 2.5)
                        } else {
                            s.horses[i].needs.energy = min(100, s.horses[i].needs.energy + Double(dt) * 1.2)
                        }
                    }
                }
            }

            let dx = Double(horse.position.x - lastPos.x)
            let dy = Double(horse.position.y - lastPos.y)
            let dist = (dx * dx + dy * dy).squareRoot()
            rideMeterAccum += dist * 0.12 // world units → approx meters
            if horse.gait == .gallop { gallopAccum += Double(dt) }
            if jumped { session.mutate { $0.trackRide(meters: 0, gallopSeconds: 0, jumped: true) } }
        } else if session.leading {
            // Lead: player walks; horse follows at walk + lead rope line (P07)
            let walk: CGFloat = 130
            horse.position.x += steer * walk * dt
            groundY += depth * walk * dt
            horse.position.y = groundY
            if abs(steer) > 0.1 || abs(depth) > 0.1 {
                horse.setGait(.walk)
            } else {
                horse.setGait(.halt)
            }
            horse.update(deltaTime: dt)
            rider.isHidden = true
            _ = controls.consumeJump()
            if childNode(withName: "leadRope") == nil {
                let rope = SKShapeNode()
                rope.name = "leadRope"
                // Soft leather lead (ranch brown, not harsh fence gray)
                rope.strokeColor = SKColor(red: 0.42, green: 0.28, blue: 0.16, alpha: 0.85)
                rope.lineWidth = 2.6
                rope.lineCap = .round
                rope.glowWidth = 0.8
                rope.zPosition = GraphicsEngine.Depth.actors.rawValue - 1
                addChild(rope)
            }
            if let rope = childNode(withName: "leadRope") as? SKShapeNode {
                let path = CGMutablePath()
                let hand = CGPoint(x: horse.position.x - horse.heading * 28, y: horse.position.y + 18)
                let poll = CGPoint(x: horse.position.x + horse.heading * 42, y: horse.position.y + 38)
                // Soft sagging curve (never a stiff straight ruler)
                let mid = CGPoint(
                    x: (hand.x + poll.x) * 0.5,
                    y: min(hand.y, poll.y) - 10
                )
                path.move(to: hand)
                path.addQuadCurve(to: poll, control: mid)
                rope.path = path
            }
        } else {
            childNode(withName: "leadRope")?.removeFromParent()
            let walk: CGFloat = 140
            horse.position.x += steer * walk * dt
            groundY += depth * walk * dt
            horse.position.y = groundY
            horse.setGait(.halt)
            rider.isHidden = true
            _ = controls.consumeJump()
        }
        lastPos = horse.position

        if currentTime - rideFlush > 1.0 {
            rideFlush = currentTime
            if rideMeterAccum > 0 || gallopAccum > 0 {
                let m = rideMeterAccum
                let g = gallopAccum
                rideMeterAccum = 0
                gallopAccum = 0
                session.mutate { $0.trackRide(meters: m, gallopSeconds: g, jumped: false) }
            }
        }

        // Live show course (P13)
        if var run = session.showRun, run.active {
            let air = abs(horse.position.y - groundY) > 8
            run.tick(dt: TimeInterval(dt), position: horse.position, gait: horse.gait, airborne: air)
            session.showRun = run
            refreshShowMarkerHits()
            if run.justCleared != nil || run.justFaulted != nil {
                run.justCleared = nil
                run.justFaulted = nil
                session.showRun = run
            }
            if run.finished {
                finishShow(run)
            }
        }

        let margin: CGFloat = 80
        let world = RanchWorld.worldSize
        horse.position.x = max(margin, min(world.width - margin, horse.position.x))
        groundY = max(140, min(world.height * 0.62, groundY))

        nearestPlace = nil
        var best = CGFloat.greatestFiniteMagnitude
        for place in WorldPlace.allCases {
            let d = hypot(horse.position.x - place.point.x, horse.position.y - place.point.y)
            if d < place.radius {
                session.mutate { $0.discover(place) }
                if d < best { best = d; nearestPlace = place }
            }
        }

        nearestWildId = nil
        for (id, node) in wildNodes {
            let d = hypot(horse.position.x - node.position.x, horse.position.y - node.position.y)
            if d < 90 { nearestWildId = id }
            // Skittish wilds drift away when approached closely (P12)
            if d < 70, let rec = session.save.horses.first(where: { $0.id == id }), rec.wild, rec.bonded < 40 {
                let awayX = node.position.x - horse.position.x
                let awayY = node.position.y - horse.position.y
                let len = max(1, hypot(awayX, awayY))
                node.position.x += (awayX / len) * 40 * dt
                node.position.y += (awayY / len) * 30 * dt
                node.setGait(.trot)
                node.update(deltaTime: dt)
            } else if d > 120 {
                node.setGait(.halt)
            }
        }

        updatePrompt()
        LocaleAudio.setBed(for: nearestPlace)
        if let night = childNode(withName: "nightTint") as? SKSpriteNode {
            // Ease into dusk: warm amber twilight → cool indigo midnight (Horse Tales)
            let blend = CGFloat(session.save.clock.skyBlend)
            night.alpha = blend * (0.38 + blend * 0.16)
            night.color = SKColor(
                red: 0.22 - blend * 0.12,
                green: 0.14 - blend * 0.04,
                blue: 0.20 + blend * 0.14,
                alpha: 1
            )
            if let stars = childNode(withName: "nightStars") {
                stars.alpha = max(0, (blend - 0.35) * 1.4)
            }
        }
        GraphicsEngine.syncDayLighting(camera: cameraNode, skyBlend: session.save.clock.skyBlend)
        if session.save.weathered < lastWeathered - 0.05 {
            lastWeathered = session.save.weathered
            RanchWorld.refreshDebris(in: self, weathered: session.save.weathered)
        }

        // Camera: velocity lookahead + critically-damped spring (browser-smooth glide)
        let lookAheadX = horse.heading * (48 + horse.gait.speed * 0.14)
        let lookAheadY = (groundY - cameraNode.position.y) * 0.025
        let target = CGPoint(x: horse.position.x + lookAheadX, y: horse.position.y + lookAheadY + 18)
        // Slightly softer spring — Horse Tales glide, less snap
        let stiffness: CGFloat = 18
        let damping: CGFloat = 7.6
        let ax = (target.x - cameraNode.position.x) * stiffness - camVelX * damping
        let ay = (target.y - cameraNode.position.y) * stiffness - camVelY * damping
        camVelX += ax * dt
        camVelY += ay * dt
        cameraNode.position.x += camVelX * dt
        cameraNode.position.y += camVelY * dt

        if Int(currentTime * 2) % 2 == 0 { refreshHUD() }
    }

    private func spawnHoofDust(at point: CGPoint) {
        // Layered soft puffs — Horse Tales trail dust (web TrailFx feel)
        for i in 0..<4 {
            let cool = i >= 2
            let puff = SKSpriteNode(
                texture: TextureFactory.softShadow(size: CGSize(width: 64, height: 32)),
                size: CGSize(width: 28 + CGFloat(i) * 9 + CGFloat.random(in: 0...12), height: 10 + CGFloat(i) * 3.5 + CGFloat.random(in: 0...7))
            )
            puff.position = CGPoint(x: point.x + CGFloat.random(in: -10...10), y: point.y + CGFloat(i) * 2)
            puff.zPosition = GraphicsEngine.Depth.fx.rawValue
            puff.alpha = 0.46 - CGFloat(i) * 0.07
            puff.color = cool
                ? SKColor(red: 0.70, green: 0.68, blue: 0.62, alpha: 1)
                : SKColor(red: 0.82, green: 0.73, blue: 0.56, alpha: 1) // web dust 0xcbb892
            puff.colorBlendFactor = 0.66
            puff.blendMode = .alpha
            addChild(puff)
            let dur = 0.44 + Double(i) * 0.11
            puff.run(.sequence([
                .group([
                    .moveBy(x: CGFloat.random(in: -30...30), y: CGFloat.random(in: 6...28), duration: dur),
                    .fadeOut(withDuration: dur),
                    .scale(to: 1.75 + CGFloat(i) * 0.16, duration: dur)
                ]),
                .removeFromParent()
            ]))
        }
    }

    private func spawnGrassKick(at point: CGPoint) {
        for i in 0..<7 {
            // Ochre-sage blades (match meadow, not neon lime)
            let warm = i % 3 != 0
            let cream = i % 5 == 0
            let blade = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: cream
                        ? SKColor(red: 0.86, green: 0.82, blue: 0.52, alpha: 1)
                        : (warm
                            ? SKColor(red: 0.58, green: 0.62, blue: 0.34, alpha: 1)
                            : SKColor(red: 0.42, green: 0.58, blue: 0.32, alpha: 1)),
                    size: CGSize(width: 12, height: 20),
                    corner: 4,
                    key: cream ? "grass-kick-v5-cream" : (warm ? "grass-kick-v5-warm" : "grass-kick-v5")
                ),
                size: CGSize(width: 4 + CGFloat.random(in: 0...5), height: 10 + CGFloat.random(in: 0...8))
            )
            blade.position = point
            blade.zPosition = GraphicsEngine.Depth.fx.rawValue + 1
            blade.alpha = 0.82
            blade.zRotation = CGFloat.random(in: -0.8...0.8)
            addChild(blade)
            blade.run(.sequence([
                .group([
                    .moveBy(x: CGFloat.random(in: -34...34), y: CGFloat.random(in: 10...38), duration: 0.48),
                    .fadeOut(withDuration: 0.48),
                    .rotate(byAngle: CGFloat.random(in: -1.8...1.8), duration: 0.48)
                ]),
                .removeFromParent()
            ]))
        }
    }

    private func updatePrompt() {
        if let wid = nearestWildId {
            promptLabel.text = "Tap Interact: tame wild horse"
            return
        }
        if let run = session.showRun, run.active {
            promptLabel.text = "\(run.kind.label): \(run.progressText)"
            return
        }
        guard let place = nearestPlace else {
            promptLabel.text = session.toast.isEmpty ? "Stick · Gait · Jump · Interact near hubs" : session.toast
            return
        }
        switch place {
        case .barn: promptLabel.text = "Barn: Feed · refill loft"
        case .well: promptLabel.text = "Well: Water horse"
        case .washRack: promptLabel.text = "Wash rack: Wash horse"
        case .lawn: promptLabel.text = "Lawn: Mow (need mower)"
        case .house:
            promptLabel.text = (session.save.clock.isNight || session.save.clock.hour >= 18)
                ? "Home: sleep until morning"
                : "Home · Quests · day \(session.save.clock.dayIndex)"
        case .pasture:
            if session.mounted { promptLabel.text = "Pasture: dismount · Interact = turnout" }
            else if session.leading { promptLabel.text = "Leading — Interact to mount" }
            else { promptLabel.text = "Pasture: mount · lead · stalls" }
        case .gardenPlots: promptLabel.text = "Garden: plant · water · harvest"
        case .orchard, .forest, .beach, .wildMeadow:
            if let r = place.gatherResourceId {
                promptLabel.text = "\(place.label): gather \(r)"
            } else {
                promptLabel.text = place.label
            }
        case let p where p.isShop:
            promptLabel.text = "\(p.label): open shop"
        case let p where p.isShow:
            promptLabel.text = "\(p.label): enter show"
        case .townPlaza: promptLabel.text = "Town plaza"
        default: promptLabel.text = place.label
        }
        if !session.toast.isEmpty { promptLabel.text = session.toast }
    }

    /// Called from SwiftUI interact button / double-tap.
    func interact() {
        LocaleAudio.playInteract(.tap)
        if let wid = nearestWildId {
            var msg = ""
            session.mutate { msg = $0.tryTame(wildId: wid) }
            session.flash(msg)
            if let h = session.save.horses.first(where: { $0.id == wid }), !h.wild {
                wildNodes[wid]?.removeFromParent()
                wildNodes[wid] = nil
            }
            return
        }
        guard let place = nearestPlace else {
            session.panel = .travel
            return
        }
        switch place {
        case .barn:
            // Feed + open stalls when multi-horse
            session.mutate { $0.refillBarnFeed() }
            var msg = ""
            session.mutate { msg = $0.careFeed() }
            session.flash(msg)
            if session.save.horses.filter(\.owned).count > 1 {
                session.panel = .stalls
            }
        case .well:
            var msg = ""
            session.mutate { msg = $0.careWater() }
            session.flash(msg)
        case .washRack:
            var msg = ""
            session.mutate { msg = $0.careWash() }
            session.flash(msg)
        case .pasture:
            if session.mounted {
                var msg = ""
                session.mutate { msg = $0.turnoutActive() }
                session.mounted = false
                session.leading = false
                horse.setGait(.halt)
                session.flash(msg)
            } else if session.leading {
                session.leading = false
                session.mounted = true
                session.flash("Mounted")
            } else {
                // Cycle: open stalls first if multiple; else start lead
                let owned = session.save.horses.filter(\.owned)
                if owned.count > 1 {
                    session.panel = .stalls
                } else {
                    session.mutate { _ = $0.stallActiveFromPasture() }
                    session.leading = true
                    session.flash("Leading \(session.save.activeHorse?.name ?? "horse")")
                }
            }
        case .house:
            // Interact at house: sleep if night-ish, else quests
            if session.save.clock.isNight || session.save.clock.hour >= 18 {
                var msg = ""
                session.mutate { msg = $0.sleepUntilMorning() }
                session.flash(msg)
            } else {
                session.panel = .quests
            }
        case .lawn:
            var msg = ""
            session.mutate { msg = $0.mowLawn() }
            RanchWorld.refreshLawnTint(in: self, lawnHeight: session.save.lawnHeight)
            session.flash(msg)
        case .gardenPlots:
            session.panel = .farm
        case .orchard, .forest, .beach:
            var msg = ""
            session.mutate { msg = $0.gatherAtPlace(place) }
            session.flash(msg)
        case .wildMeadow:
            if nearestWildId == nil {
                var msg = ""
                session.mutate { msg = $0.gatherAtPlace(.wildMeadow) }
                session.flash(msg)
            }
        case .maryTreats:
            openNPC(place, shop: "treat")
        case .rayBoutique:
            openNPC(place, shop: nil, wardrobeIfOwned: true, clothes: true)
        case .garyTack:
            openNPC(place, shop: nil, wardrobeIfOwned: true, clothes: false)
        case .markEquipment:
            openNPC(place, shop: "equipment")
        case .frankGarden:
            openNPC(place, shop: "plant")
        case .rosaHorses:
            openNPC(place, shop: nil, rosa: true)
        case .juanBreeding:
            openNPC(place, shop: nil, juan: true)
        case .jumpArena: session.panel = .show(.jumping)
        case .dressageArena:
            if session.mounted, !horse.gait.isDressage {
                horse.setGait(.passage)
                session.flash("Dressage: Passage — step gait for piaffe / pirouette")
            }
            session.panel = .show(.dressage)
        case .barrelArena: session.panel = .show(.barrel)
        case .raceTrack: session.panel = .show(.racing)
        default:
            session.flash(place.label)
        }
        session.persist()
        refreshHUD()
    }

    private func openNPC(
        _ place: WorldPlace,
        shop: String?,
        wardrobeIfOwned: Bool = false,
        clothes: Bool = true,
        rosa: Bool = false,
        juan: Bool = false
    ) {
        var line = ""
        session.mutate { line = $0.talkToNPC(at: place) ?? "" }
        if !line.isEmpty {
            // Brief talk toast then open commerce
            session.flash(line)
        }
        if rosa { session.panel = .rosa; return }
        if juan { session.panel = .juan; return }
        if wardrobeIfOwned {
            if clothes, session.save.ownedOutfits.count > 1 {
                session.panel = .wardrobe; return
            }
            if !clothes, session.save.ownedTack.count > 1 {
                session.panel = .wardrobe; return
            }
            session.panel = .shop(clothes ? "clothes" : "tack")
            return
        }
        if let shop { session.panel = .shop(shop) }
    }

    func refreshRiderLook() {
        rider.apply(look: session.save.look)
    }

    func refreshActiveHorse() {
        if let coat = session.save.activeHorse?.coat {
            horse.apply(coat: coat)
        }
        refreshRiderLook()
        refreshHUD()
    }

    func careBrush() {
        var msg = ""
        session.mutate { msg = $0.careBrush() }
        session.flash(msg)
        refreshHUD()
    }

    func careWater() {
        var msg = ""
        session.mutate { msg = $0.careWater() }
        session.flash(msg)
        refreshHUD()
    }

    func teleport(to place: WorldPlace) {
        guard session.save.canFastTravel(to: place) else {
            session.flash("Discover \(place.label) first")
            return
        }
        horse.position = place.point
        groundY = place.point.y
        lastPos = horse.position
        session.flash("Traveled to \(place.label)")
        session.persist()
    }

    func beginShow(_ kind: ShowKind) {
        clearShowMarkers()
        session.mounted = true
        session.leading = false
        teleport(to: kind.place)
        let run = ShowRuntime.start(kind)
        session.showRun = run
        placeShowMarkers(run)
        session.panel = .none
        session.flash("\(kind.label) — ride the markers (\(run.targetClears))")
        if kind == .dressage { horse.setGait(.passage) }
        if kind == .racing { horse.setGait(.canter) }
    }

    private func placeShowMarkers(_ run: ShowRuntime) {
        let letters = ["A", "B", "C", "D", "E", "F"]
        for (i, p) in run.markers.enumerated() {
            if run.kind == .jumping {
                let fence = SKSpriteNode(
                    texture: PainterlySprites.jumpFence(),
                    size: CGSize(width: 56, height: 36)
                )
                fence.position = p
                fence.zPosition = 24
                fence.name = "showMark"
                fence.userData = NSMutableDictionary()
                fence.userData?["idx"] = i
                addChild(fence)
                showMarkerNodes.append(fence)
            } else {
                let ring = SKShapeNode(circleOfRadius: run.kind == .barrel ? 14 : 16)
                ring.strokeColor = Theme.accent
                ring.lineWidth = 2
                ring.fillColor = Theme.accent.withAlphaComponent(0.15)
                ring.position = p
                ring.zPosition = 25
                ring.name = "showMark"
                addChild(ring)
                showMarkerNodes.append(ring)
            }
            let lab = SKLabelNode(fontNamed: "AvenirNext-Bold")
            lab.text = letters[i % letters.count]
            lab.fontSize = 12
            lab.fontColor = Theme.hudInk
            lab.verticalAlignmentMode = .center
            lab.position = CGPoint(x: p.x, y: p.y + 26)
            lab.zPosition = 26
            lab.name = "showMark"
            addChild(lab)
            showMarkerNodes.append(lab)
        }
    }

    private func clearShowMarkers() {
        showMarkerNodes.forEach { $0.removeFromParent() }
        showMarkerNodes.removeAll()
        enumerateChildNodes(withName: "showMark") { n, _ in n.removeFromParent() }
    }

    private func refreshShowMarkerHits() {
        guard let run = session.showRun else { return }
        if let cleared = run.justCleared {
            LocaleAudio.playInteract(.clear)
            animateMarker(index: cleared, railDown: false)
        }
        if let faulted = run.justFaulted {
            LocaleAudio.playInteract(.fault)
            animateMarker(index: faulted, railDown: true)
        }
        for (i, hit) in run.hit.enumerated() where hit {
            let nodeIdx = i * 2
            if nodeIdx < showMarkerNodes.count {
                showMarkerNodes[nodeIdx].alpha = run.railDown[i] ? 0.55 : 0.3
            }
        }
    }

    private func animateMarker(index: Int, railDown: Bool) {
        let nodeIdx = index * 2
        guard nodeIdx < showMarkerNodes.count else { return }
        let node = showMarkerNodes[nodeIdx]
        if railDown {
            node.run(.sequence([
                .group([
                    .rotate(toAngle: .pi / 2.4, duration: 0.28),
                    .moveBy(x: 8, y: -10, duration: 0.28),
                    .fadeAlpha(to: 0.45, duration: 0.28)
                ])
            ]))
        } else {
            node.run(.sequence([
                .group([
                    .scale(to: 1.12, duration: 0.12),
                    .fadeAlpha(to: 0.35, duration: 0.2)
                ]),
                .scale(to: 1.0, duration: 0.1)
            ]))
        }
    }

    private func finishShow(_ run: ShowRuntime) {
        let final = max(5, min(100, run.score))
        session.mutate { s in
            s.coins += max(5, final / 2)
            s.addXP(max(8, final / 3))
            s.bump("shows")
            if final >= 70 {
                if let i = s.inventory.firstIndex(where: { $0.id == "ribbon" }) {
                    s.inventory[i].qty += 1
                } else {
                    s.inventory.append(InventoryItem(id: "ribbon", qty: 1))
                }
            }
            s.syncQuests()
        }
        let ribbon = final >= 70 ? " · ribbon!" : ""
        session.flash("\(run.kind.label) finished — \(final) pts (\(run.faults) faults)\(ribbon)")
        session.showRun = nil
        clearShowMarkers()
        refreshHUD()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches {
            let loc = t.location(in: self)
            let camLoc = t.location(in: cameraNode)
            if abs(camLoc.x) < 120 && camLoc.y < -size.height / 2 + 160 && camLoc.y > -size.height / 2 + 100 {
                interact()
                continue
            }
            controls.begin(t, in: self)
            _ = loc
        }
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
