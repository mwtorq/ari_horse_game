import Combine
import Foundation
import QuartzCore
import SceneKit
import UIKit

/// Full-game immersive SceneKit controller — ride, care, hubs, shows, wilds (B5/B9).
final class ImmersiveGameController: NSObject, ObservableObject, SCNSceneRendererDelegate {
    let session: GameSession
    let scnScene = SCNScene()
    private(set) var ranchRoot: SCNNode!
    private(set) var horse: Horse3DNode!
    private var rider: Rider3DNode!
    private var wildNodes: [String: Horse3DNode] = [:]
    private var showMarkerNodes: [SCNNode] = []

    @Published var promptText: String = ""
    @Published var hudLine: String = ""
    @Published var gaitLabel: String = "Halt"

    var steer: Float = 0
    var depth: Float = 0
    private var pendingGaitDelta: Int = 0
    private var pendingJump = false
    private var pendingDressage = false
    private var displayLink: CADisplayLink?
    private var lastTime: CFTimeInterval = 0
    private var jumpVelocity: Float = 0
    private var nearestPlace: WorldPlace?
    private var nearestWildId: String?
    private var lastPos2D: CGPoint = .zero
    private var rideMeterAccum: Double = 0
    private var gallopAccum: Double = 0
    private var rideFlush: CFTimeInterval = 0
    private var lastWeathered: Double = 1
    private(set) var cameraNode: SCNNode!
    private var lookYaw: Float = 0.35
    private var lookPitch: Float = -0.22
    private var lookDragOrigin: (Float, Float)?
    private var didRenderOnce = false
    private var densifyArmed = false

    init(session: GameSession) {
        self.session = session
        super.init()
        buildWorld()
        // Snap camera immediately so the first frame is not (0,0,0) → fog white.
        snapCamera()
    }

    func attach(to view: SCNView) {
        view.scene = scnScene
        view.pointOfView = cameraNode
        view.delegate = self
        view.backgroundColor = RanchPalette.skyMid
        // Prefer no MSAA on first present — sim Apple2 + large ranch has aborted Metal.
        view.antialiasingMode = .none
        view.preferredFramesPerSecond = 60
        view.isPlaying = true
        view.allowsCameraControl = false
        view.autoenablesDefaultLighting = false
        if #available(iOS 13.0, *) {
            view.rendersContinuously = true
        }
        snapCamera()
        if displayLink == nil {
            let link = CADisplayLink(target: self, selector: #selector(tick(_:)))
            link.add(to: .main, forMode: .common)
            displayLink = link
        }
        // Ready marker only from didRenderScene — never a timed fallback (masks freezes).
    }

    /// SCNSceneRendererDelegate — mark CI ready after a real frame; arm densify after that.
    func renderer(_ renderer: SCNSceneRenderer, didRenderScene scene: SCNScene, atTime time: TimeInterval) {
        guard !didRenderOnce else { return }
        didRenderOnce = true
        if renderer.pointOfView == nil {
            renderer.pointOfView = cameraNode
        }
        SimReadyMarker.mark("ranch")
        // Densify attach owns the main queue until ranch stream 100%. Deferred grass + HT
        // accents pause until then (46321458338: Soft tips stuck ~45% while accents/grass ran).
        if !densifyArmed {
            densifyArmed = true
            DensifyStreamer.shared.armForScene()
            if !DensifyGate.isOff {
                DensifySoftRuntime.applyAll(on: ranchRoot)
            }
            DensifyStreamer.shared.onRanchStream100 { [weak self] in
                guard let self else { return }
                SimReadyMarker.densifyLog("resuming deferred grass + HT accents after stream 100%")
                RanchSCNWorld.scheduleDeferredPastureGrass(into: self.ranchRoot)
                HorseTalesLook3D.scheduleDeferredAccents(on: self.ranchRoot)
            }
        }
    }

    func detach() {
        displayLink?.invalidate()
        displayLink = nil
    }

    func bumpGait(_ delta: Int) { pendingGaitDelta += delta }
    func requestJump() { pendingJump = true }
    func requestDressage() { pendingDressage = true }
    func lookFromDrag(translation: CGSize) {
        if lookDragOrigin == nil {
            lookDragOrigin = (lookYaw, lookPitch)
        }
        guard let origin = lookDragOrigin else { return }
        lookYaw = origin.0 + Float(translation.width) * 0.004
        lookPitch = max(-0.55, min(0.15, origin.1 + Float(translation.height) * 0.003))
    }

    func endLookDrag() { lookDragOrigin = nil }

    func interact() {
        LocaleAudio.playInteract(.tap)
        if let wid = nearestWildId {
            var msg = ""
            session.mutate { msg = $0.tryTame(wildId: wid) }
            session.flash(msg)
            if let h = session.save.horses.first(where: { $0.id == wid }), !h.wild {
                wildNodes[wid]?.removeFromParentNode()
                wildNodes[wid] = nil
            }
            refreshHUD()
            return
        }
        guard let place = nearestPlace else {
            session.panel = .travel
            return
        }
        switch place {
        case .barn:
            session.mutate { $0.refillBarnFeed() }
            var msg = ""
            session.mutate { msg = $0.careFeed() }
            session.flash(msg)
            if session.save.horses.filter(\.owned).count > 1 { session.panel = .stalls }
        case .well:
            var msg = ""; session.mutate { msg = $0.careWater() }; session.flash(msg)
        case .washRack:
            var msg = ""; session.mutate { msg = $0.careWash() }; session.flash(msg)
        case .pasture:
            if session.mounted {
                var msg = ""; session.mutate { msg = $0.turnoutActive() }
                session.mounted = false
                session.leading = false
                horse.setGait(.halt)
                session.flash(msg)
            } else if session.leading {
                session.leading = false
                session.mounted = true
                session.flash("Mounted")
            } else {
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
            if session.save.clock.isNight || session.save.clock.hour >= 18 {
                var msg = ""; session.mutate { msg = $0.sleepUntilMorning() }; session.flash(msg)
            } else {
                session.panel = .quests
            }
        case .lawn:
            var msg = ""; session.mutate { msg = $0.mowLawn() }
            RanchSCNWorld.refreshLawn(in: ranchRoot, lawnHeight: session.save.lawnHeight)
            session.flash(msg)
        case .gardenPlots: session.panel = .farm
        case .orchard, .forest, .beach:
            var msg = ""; session.mutate { msg = $0.gatherAtPlace(place) }; session.flash(msg)
        case .wildMeadow:
            if nearestWildId == nil {
                var msg = ""; session.mutate { msg = $0.gatherAtPlace(.wildMeadow) }; session.flash(msg)
            }
        case .maryTreats: openNPC(place, shop: "treat")
        case .rayBoutique: openNPC(place, shop: nil, wardrobeIfOwned: true, clothes: true)
        case .garyTack: openNPC(place, shop: nil, wardrobeIfOwned: true, clothes: false)
        case .markEquipment: openNPC(place, shop: "equipment")
        case .frankGarden: openNPC(place, shop: "plant")
        case .rosaHorses: openNPC(place, shop: nil, rosa: true)
        case .juanBreeding: openNPC(place, shop: nil, juan: true)
        case .jumpArena: session.panel = .show(.jumping)
        case .dressageArena:
            if session.mounted, !horse.gait.isDressage {
                horse.setGait(.passage)
                session.flash("Dressage: Passage — step gait for piaffe / pirouette")
            }
            session.panel = .show(.dressage)
        case .barrelArena: session.panel = .show(.barrel)
        case .raceTrack: session.panel = .show(.racing)
        default: session.flash(place.label)
        }
        session.persist()
        refreshHUD()
    }

    func careBrush() {
        var msg = ""; session.mutate { msg = $0.careBrush() }; session.flash(msg); refreshHUD()
    }

    func careWater() {
        var msg = ""; session.mutate { msg = $0.careWater() }; session.flash(msg); refreshHUD()
    }

    func teleport(to place: WorldPlace) {
        guard session.save.canFastTravel(to: place) else {
            session.flash("Discover \(place.label) first")
            return
        }
        let p = WorldCoords3D.place(place)
        horse.position = SCNVector3(p.x, 0, p.z)
        lastPos2D = WorldCoords3D.to2D(horse.position)
        session.flash("Traveled to \(place.label)")
        session.persist()
    }

    /// Hub nearest the horse (world-map "you are here" pin).
    func closestHub() -> WorldPlace {
        let p = WorldCoords3D.to2D(horse.position)
        return WorldPlace.allCases.min {
            hypot($0.point.x - p.x, $0.point.y - p.y) < hypot($1.point.x - p.x, $1.point.y - p.y)
        } ?? .pasture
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

    func refreshRiderLook() {
        rider.apply(look: session.save.look)
        HorseTalesLook3D.polishRiderFabric(on: rider)
        HorseTalesRiderLook3D.apply(on: rider, look: session.save.look)
    }

    func refreshActiveHorse() {
        if let coat = session.save.activeHorse?.coat {
            horse.apply(coat: coat)
            HorseTalesCoatMaps3D.polishCoatFull(on: horse, coat: coat)
        }
        let tackId = session.save.activeHorse?.tackId ?? "english_brown"
        HorseTalesLook3D.ensureTackMaterials(on: horse, english: !tackId.contains("western"))
        refreshRiderLook()
        refreshHUD()
    }

    // MARK: - Private

    private func buildWorld() {
        lastWeathered = session.save.weathered
        ranchRoot = RanchSCNWorld.build(
            into: scnScene,
            farmName: session.save.farmName,
            weathered: session.save.weathered,
            lawnHeight: session.save.lawnHeight
        )

        let coat = session.save.activeHorse?.coat ?? .bay
        horse = Horse3DNode(coat: coat)
        horse.position = WorldCoords3D.place(.pasture)
        ranchRoot.addChildNode(horse)

        rider = Rider3DNode(look: session.save.look)
        // Prefer seat anchor so authored rider sits in saddle without clip
        horse.seatAnchor.addChildNode(rider)
        rider.isHidden = true

        for h in session.save.horses where h.wild {
            let node = Horse3DNode(coat: h.coat)
            node.scale = SCNVector3(0.9, 0.9, 0.9)
            let hx = h.homeX.map { CGFloat($0) } ?? WorldPlace.wildMeadow.point.x
            let hy = h.homeY.map { CGFloat($0) } ?? WorldPlace.wildMeadow.point.y
            node.position = WorldCoords3D.to3D(CGPoint(x: hx, y: hy))
            node.name = h.id
            ranchRoot.addChildNode(node)
            wildNodes[h.id] = node
        }

        cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        scnScene.rootNode.addChildNode(cameraNode)

        // HT Emerald Valley look — lighting/materials/camera (owns look; densify owns world densify)
        HorseTalesLook3D.applyFullLook(
            scene: scnScene,
            ranchRoot: ranchRoot,
            camera: cameraNode,
            horse: horse,
            rider: rider,
            wilds: Array(wildNodes.values)
        )
        let tackId = session.save.activeHorse?.tackId ?? "english_brown"
        HorseTalesLook3D.ensureTackMaterials(on: horse, english: !tackId.contains("western"))
        if let coat = session.save.activeHorse?.coat {
            HorseTalesCoatMaps3D.polishCoatFull(on: horse, coat: coat)
        }
        HorseTalesRiderLook3D.apply(on: rider, look: session.save.look)
        // Rider USDZ attaches next main turn — re-apply once authored mesh is present.
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            HorseTalesRiderLook3D.apply(on: self.rider, look: self.session.save.look)
            SimDiagGate.applyRiderBlinn(on: self.rider, scene: self.scnScene)
            SimDiagDump.dumpRanch(scene: self.scnScene, rider: self.rider, ranchRoot: self.ranchRoot)
        }
        for (id, node) in wildNodes {
            if let rec = session.save.horses.first(where: { $0.id == id }) {
                HorseTalesCoatMaps3D.polishCoatFull(on: node, coat: rec.coat)
            }
        }

        lastPos2D = WorldCoords3D.to2D(horse.position)
        refreshHUD()
        updatePrompt()
    }

    @objc private func tick(_ link: CADisplayLink) {
        let now = link.timestamp
        let dt: Float
        if lastTime == 0 { dt = 1.0 / 60.0 }
        else { dt = Float(min(1.0 / 20.0, now - lastTime)) }
        lastTime = now

        session.mutate { $0.advance(realDelta: TimeInterval(dt)) }

        if pendingGaitDelta != 0 {
            horse.setGait(horse.gait.stepped(by: pendingGaitDelta))
            pendingGaitDelta = 0
            refreshHUD()
        }
        if pendingDressage {
            pendingDressage = false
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

        let steer = self.steer
        let depth = self.depth
        if abs(steer) > 0.12 {
            horse.headingYaw += -steer * dt * 1.8
        }

        var jumped = false
        if session.mounted {
            let energy = session.save.activeHorse?.needs.energy ?? 100
            if energy < 15, horse.gait.rawValue > Gait.walk.rawValue {
                horse.setGait(.walk)
            }
            let speedMul: Float = energy < 25 ? 0.55 : energy < 50 ? 0.8 : 1
            let speed = horse.gait.speedMeters * speedMul
            if speed > 0 {
                let yaw = horse.headingYaw
                let forward = SCNVector3(sin(yaw), 0, cos(yaw))
                let right = SCNVector3(cos(yaw), 0, -sin(yaw))
                horse.position.x += forward.x * speed * dt * (abs(steer) < 0.12 ? 1 : 0.7)
                horse.position.z += forward.z * speed * dt * (abs(steer) < 0.12 ? 1 : 0.7)
                horse.position.x += right.x * steer * speed * dt * 0.35
                horse.position.z += right.z * steer * speed * dt * 0.35
                horse.position.x += forward.x * depth * speed * dt * 0.25
                horse.position.z += forward.z * depth * speed * dt * 0.25
            }
            if pendingJump, abs(jumpVelocity) < 1 {
                jumpVelocity = 5.5
                jumped = true
            }
            pendingJump = false

            if horse.gait == .pirouette {
                horse.headingYaw += steer * 1.8 * dt
            }

            var airY = horse.position.y
            if jumpVelocity != 0 || airY > 0.02 {
                jumpVelocity -= 12 * dt
                airY += jumpVelocity * dt
                if airY <= 0 { airY = 0; jumpVelocity = 0 }
            }
            horse.position.y = airY
            horse.update(deltaTime: dt)
            rider.isHidden = false

            if Int(now * 4) % 4 == 0 {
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

            let p2 = WorldCoords3D.to2D(horse.position)
            let dx = Double(p2.x - lastPos2D.x)
            let dy = Double(p2.y - lastPos2D.y)
            rideMeterAccum += (dx * dx + dy * dy).squareRoot() * 0.12
            if horse.gait == .gallop { gallopAccum += Double(dt) }
            if jumped { session.mutate { $0.trackRide(meters: 0, gallopSeconds: 0, jumped: true) } }
        } else if session.leading {
            let walk: Float = 3.2
            let yaw = lookYaw
            horse.headingYaw = yaw
            horse.position.x += sin(yaw) * depth * walk * dt + cos(yaw) * steer * walk * dt
            horse.position.z += cos(yaw) * depth * walk * dt + -sin(yaw) * steer * walk * dt
            horse.position.y = 0
            horse.setGait(abs(steer) > 0.1 || abs(depth) > 0.1 ? .walk : .halt)
            horse.update(deltaTime: dt)
            rider.isHidden = true
            pendingJump = false
        } else {
            let walk: Float = 3.5
            let yaw = lookYaw
            // On foot: move a proxy at horse position for roam until mount
            horse.position.x += sin(yaw) * depth * walk * dt + cos(yaw) * steer * walk * dt
            horse.position.z += cos(yaw) * depth * walk * dt + -sin(yaw) * steer * walk * dt
            horse.position.y = 0
            horse.setGait(.halt)
            horse.update(deltaTime: dt)
            rider.isHidden = true
            pendingJump = false
        }
        lastPos2D = WorldCoords3D.to2D(horse.position)

        if now - rideFlush > 1.0 {
            rideFlush = now
            if rideMeterAccum > 0 || gallopAccum > 0 {
                let m = rideMeterAccum
                let g = gallopAccum
                rideMeterAccum = 0
                gallopAccum = 0
                session.mutate { $0.trackRide(meters: m, gallopSeconds: g, jumped: false) }
            }
        }

        if var run = session.showRun, run.active {
            let air = horse.position.y > 0.15
            run.tick(dt: TimeInterval(dt), position: WorldCoords3D.to2D(horse.position), gait: horse.gait, airborne: air)
            session.showRun = run
            if run.justCleared != nil { LocaleAudio.playInteract(.clear); run.justCleared = nil; session.showRun = run }
            if run.justFaulted != nil { LocaleAudio.playInteract(.fault); run.justFaulted = nil; session.showRun = run }
            if run.finished { finishShow(run) }
        }

        let bounds = WorldCoords3D.worldBounds
        horse.position.x = max(bounds.minX + 2, min(bounds.maxX - 2, horse.position.x))
        horse.position.z = max(bounds.minZ + 2, min(bounds.maxZ - 2, horse.position.z))
        DensifyStreamer.shared.updateFocus(horse.position)

        nearestPlace = nil
        var best = CGFloat.greatestFiniteMagnitude
        let p2 = WorldCoords3D.to2D(horse.position)
        for place in WorldPlace.allCases {
            let d = hypot(p2.x - place.point.x, p2.y - place.point.y)
            if d < place.radius {
                session.mutate { $0.discover(place) }
                if d < best { best = d; nearestPlace = place }
            }
        }

        nearestWildId = nil
        for (id, node) in wildNodes {
            let d = hypot(node.position.x - horse.position.x, node.position.z - horse.position.z)
            if d < 2.2 { nearestWildId = id }
            if d < 1.8, let rec = session.save.horses.first(where: { $0.id == id }), rec.wild, rec.bonded < 40 {
                let awayX = node.position.x - horse.position.x
                let awayZ = node.position.z - horse.position.z
                let len = max(0.1, hypot(awayX, awayZ))
                node.position.x += (awayX / len) * 1.2 * dt
                node.position.z += (awayZ / len) * 1.2 * dt
                node.setGait(.trot)
                node.update(deltaTime: dt)
            } else if d > 3 {
                node.setGait(.halt)
            }
        }

        if session.save.weathered < lastWeathered - 0.05 {
            lastWeathered = session.save.weathered
            RanchSCNWorld.refreshDebris(in: ranchRoot, weathered: session.save.weathered)
        }

        LocaleAudio.setBed(for: nearestPlace)
        updateCamera(dt: dt)
        updatePrompt()
        if Int(now * 2) % 2 == 0 { refreshHUD() }

        // Day/night ambient — HT cool-shadow day / soft indigo night
        let night = CGFloat(session.save.clock.skyBlend)
        scnScene.background.contents = blendSky(night: night)
        HorseTalesLook3D.syncDayNight(scene: scnScene, nightBlend: night)
    }

    private func blendSky(night: CGFloat) -> UIColor {
        let day = RanchPalette.skyMid
        let dark = UIColor(red: 0.07, green: 0.09, blue: 0.20, alpha: 1)
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        day.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        dark.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        return UIColor(
            red: r1 + (r2 - r1) * night * 0.75,
            green: g1 + (g2 - g1) * night * 0.75,
            blue: b1 + (b2 - b1) * night * 0.75,
            alpha: 1
        )
    }

    private func cameraDesiredPose() -> (position: SCNVector3, lookAt: SCNVector3) {
        let follow: Float = session.mounted ? 5.2 : 3.9
        let height: Float = session.mounted ? 2.55 : 2.05
        let yaw = session.mounted ? horse.headingYaw + lookYaw * 0.15 : lookYaw
        let target = horse.position
        let desired = SCNVector3(
            target.x - sin(yaw) * follow,
            target.y + height + lookPitch * -2.5,
            target.z - cos(yaw) * follow
        )
        let lookAt = SCNVector3(target.x, target.y + 1.2, target.z)
        return (desired, lookAt)
    }

    /// Instant follow pose — avoids the origin→lerp white-fog first frames.
    private func snapCamera() {
        guard cameraNode != nil, horse != nil else { return }
        let pose = cameraDesiredPose()
        cameraNode.position = pose.position
        cameraNode.look(at: pose.lookAt)
        cameraNode.name = "activeCam"
    }

    private func updateCamera(dt: Float) {
        // HT soft follow — slightly back/high for lush canopy read
        let pose = cameraDesiredPose()
        let lerp = min(1, 6 * dt)
        cameraNode.position.x += (pose.position.x - cameraNode.position.x) * lerp
        cameraNode.position.y += (pose.position.y - cameraNode.position.y) * lerp
        cameraNode.position.z += (pose.position.z - cameraNode.position.z) * lerp
        cameraNode.look(at: pose.lookAt)
        cameraNode.name = "activeCam"
    }

    private func refreshHUD() {
        let s = session.save
        gaitLabel = horse?.gait.label ?? "Halt"
        let needs = s.activeHorse.map {
            "H\(Int($0.needs.hunger)) W\(Int($0.needs.thirst)) C\(Int($0.needs.cleanliness)) E\(Int($0.needs.energy)) ♡\(Int($0.needs.happiness))"
        } ?? ""
        hudLine = "\(s.lookProfile.playerName) · \(gaitLabel) · \(s.clock.label) · Lv\(s.level) · \(s.coins)c\n\(needs)"
        objectWillChange.send()
    }

    private func updatePrompt() {
        if let wid = nearestWildId {
            promptText = "Interact: tame wild horse"
            return
        }
        if let run = session.showRun, run.active {
            promptText = "\(run.kind.label): \(run.progressText)"
            return
        }
        guard let place = nearestPlace else {
            promptText = session.toast.isEmpty ? "Steer · Gait · Jump · Interact near hubs" : session.toast
            return
        }
        switch place {
        case .barn: promptText = "Barn: Feed · refill loft"
        case .well: promptText = "Well: Water horse"
        case .washRack: promptText = "Wash rack: Wash horse"
        case .lawn: promptText = "Lawn: Mow (need mower)"
        case .house:
            promptText = (session.save.clock.isNight || session.save.clock.hour >= 18)
                ? "Home: sleep until morning"
                : "Home · Quests · day \(session.save.clock.dayIndex)"
        case .pasture:
            if session.mounted { promptText = "Pasture: Interact = turnout" }
            else if session.leading { promptText = "Leading — Interact to mount" }
            else { promptText = "Pasture: mount · lead · stalls" }
        case .gardenPlots: promptText = "Garden: plant · water · harvest"
        case .orchard, .forest, .beach, .wildMeadow:
            if let r = place.gatherResourceId { promptText = "\(place.label): gather \(r)" }
            else { promptText = place.label }
        case let p where p.isShop: promptText = "\(p.label): open shop"
        case let p where p.isShow: promptText = "\(p.label): enter show"
        case .townPlaza: promptText = "Town plaza"
        default: promptText = place.label
        }
        if !session.toast.isEmpty { promptText = session.toast }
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
        if !line.isEmpty { session.flash(line) }
        if rosa { session.panel = .rosa; return }
        if juan { session.panel = .juan; return }
        if wardrobeIfOwned {
            if clothes, session.save.ownedOutfits.count > 1 { session.panel = .wardrobe; return }
            if !clothes, session.save.ownedTack.count > 1 { session.panel = .wardrobe; return }
            session.panel = .shop(clothes ? "clothes" : "tack")
            return
        }
        if let shop { session.panel = .shop(shop) }
    }

    private func placeShowMarkers(_ run: ShowRuntime) {
        for (i, p) in run.markers.enumerated() {
            let pos = WorldCoords3D.to3D(p)
            if run.kind == .jumping {
                let rail = SCNNode(geometry: SCNBox(width: 1.6, height: 0.9, length: 0.12, chamferRadius: 0.02))
                rail.geometry?.firstMaterial = Materials3D.wood()
                rail.position = SCNVector3(pos.x, 0.45, pos.z)
                rail.name = "showMark-\(i)"
                ranchRoot.addChildNode(rail)
                showMarkerNodes.append(rail)
            } else {
                let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.45, pipeRadius: 0.05))
                ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.4)
                ring.position = SCNVector3(pos.x, 0.15, pos.z)
                ring.name = "showMark-\(i)"
                ranchRoot.addChildNode(ring)
                showMarkerNodes.append(ring)
            }
        }
    }

    private func clearShowMarkers() {
        showMarkerNodes.forEach { $0.removeFromParentNode() }
        showMarkerNodes.removeAll()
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
}
