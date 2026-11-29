import QuartzCore
import SceneKit
import SwiftUI
import UIKit

/// Camera / phone states of the NYC apartment opening (mapped from `OpeningNYCView` beats).
enum OpeningStage3D: Equatable {
    case cityIntro
    case memoryVideo
    case ninaCue
    case hayMood
    case ringing
    case connected
    case onCall
    case photosBoth
    case photosNow
    case photosThen
    case packing
}

// MARK: - Densify anchors

/// Apartment anchors the `nyc` densify stream renders on (tip `place` / washer `place_id`).
/// Record offsets / layouts are multiplied by `scale`, then clamped to the anchor's half extents (meters).
enum OpeningAnchor: String, CaseIterable {
    case windowSill
    case coffeeTable
    case sideTable
    case floorCorner
    case wallShelf
    case kitchenCounter
    case fireEscape
    case rooftopGarden
    case avenue
    case skylineTerrace

    /// Washer `place_id` in `ranch_washers.nyc.bin` (32+, outside the ranch v1 table).
    static let firstWasherPlaceId = 32

    var washerPlaceId: Int {
        Self.firstWasherPlaceId + (Self.allCases.firstIndex(of: self) ?? 0)
    }

    /// Anchor origin in apartment space (floor y = 0, window wall z = −2.6, street y = −12).
    var origin: SCNVector3 {
        switch self {
        case .windowSill: return SCNVector3(0, 0.93, -2.47)
        case .coffeeTable: return SCNVector3(0, 0.445, -0.75)
        case .sideTable: return SCNVector3(1.35, 0.62, 0.5)
        case .floorCorner: return SCNVector3(-2.45, 0.36, -2.05)
        case .wallShelf: return SCNVector3(-2.86, 1.215, -0.6)
        case .kitchenCounter: return SCNVector3(2.62, 0.92, 1.0)
        case .fireEscape: return SCNVector3(0.9, 0.64, -3.3)
        case .rooftopGarden: return SCNVector3(-3.0, OpeningCityLayout.gardenRoofY + 0.02, -33.5)
        case .avenue: return SCNVector3(0, OpeningCityLayout.streetY, -27.5)
        case .skylineTerrace: return SCNVector3(16, OpeningCityLayout.terraceRoofY + 0.02, -64)
        }
    }

    var scale: Float {
        switch self {
        case .windowSill: return 0.4
        case .coffeeTable, .sideTable, .kitchenCounter: return 0.3
        case .floorCorner: return 0.9
        case .wallShelf: return 0.25
        case .fireEscape: return 0.55
        case .rooftopGarden: return 1.4
        case .avenue: return 1.6
        case .skylineTerrace: return 2.4
        }
    }

    var halfExtentX: Float {
        switch self {
        case .windowSill: return 2.05
        case .coffeeTable: return 0.5
        case .sideTable: return 0.2
        case .floorCorner: return 0.4
        case .wallShelf: return 0.08
        case .kitchenCounter: return 0.22
        case .fireEscape: return 1.15
        case .rooftopGarden: return 6
        case .avenue: return 40
        case .skylineTerrace: return 8
        }
    }

    var halfExtentZ: Float {
        switch self {
        case .windowSill: return 0.12
        case .coffeeTable: return 0.22
        case .sideTable: return 0.2
        case .floorCorner: return 0.4
        case .wallShelf: return 0.6
        case .kitchenCounter: return 0.7
        case .fireEscape: return 0.4
        case .rooftopGarden: return 3
        case .avenue: return 1.5
        case .skylineTerrace: return 2.5
        }
    }

    static func resolve(place: String) -> OpeningAnchor? {
        OpeningAnchor(rawValue: place)
    }

    static func resolve(placeId: Int) -> OpeningAnchor? {
        let i = placeId - firstWasherPlaceId
        return (i >= 0 && i < allCases.count) ? allCases[i] : nil
    }
}

/// Loads only the `nyc` stream shards and bakes them onto apartment anchors.
enum OpeningDensify3D {
    struct Summary {
        var tips = 0
        var washers = 0
        var unmapped = 0
    }

    /// Async entry — parse off the main thread, then bake on main via `DensifyStreamer`.
    static func applyAsync(
        anchors: [OpeningAnchor: SCNNode],
        completion: @escaping (Summary) -> Void
    ) {
        DensifyStreamer.shared.startOpeningDensify(anchors: anchors, completion: completion)
    }

    /// Sync apply kept for tests; prefers `applyAsync` at runtime.
    @discardableResult
    static func apply(anchors: [OpeningAnchor: SCNNode]) -> Summary {
        if DensifyGate.isOff { return Summary() }
        let stream = DensifySoftRuntime.nycStream
        return applyPrepared(
            tips: DensifySoftRuntime.tips(stream: stream),
            records: DensifyRanchRuntime.records(stream: stream),
            anchors: anchors
        )
    }

    /// Builds and bakes already-decoded `nyc` tips/washers onto anchors (main thread).
    @discardableResult
    static func applyPrepared(
        tips: [DensifySoftRuntime.Tip],
        records: [DensifyRanchRuntime.WasherRecord],
        anchors: [OpeningAnchor: SCNNode]
    ) -> Summary {
        var summary = Summary()
        var content: [OpeningAnchor: SCNNode] = [:]
        func bucket(_ anchor: OpeningAnchor) -> SCNNode {
            if let existing = content[anchor] { return existing }
            let node = SCNNode()
            content[anchor] = node
            return node
        }

        for tip in tips {
            guard let anchor = OpeningAnchor.resolve(place: tip.place) else {
                summary.unmapped += 1
                continue
            }
            let s = anchor.scale
            let limX = anchor.halfExtentX / s
            let limZ = anchor.halfExtentZ / s
            let tipNode = SCNNode()
            tipNode.name = "openingTip.\(tip.id)"
            for group in DensifySoftRuntime.buildGroups(
                for: tip,
                origin: SCNVector3(0, 0, 0),
                sphereSegments: 12
            ) {
                for part in group.childNodes {
                    part.position = SCNVector3(
                        clamp(part.position.x, limX),
                        part.position.y,
                        clamp(part.position.z, limZ)
                    )
                }
                tipNode.addChildNode(group)
            }
            tipNode.scale = SCNVector3(s, s, s)
            bucket(anchor).addChildNode(tipNode)
            summary.tips += 1
        }

        for record in records {
            guard let anchor = OpeningAnchor.resolve(placeId: record.placeId) else {
                summary.unmapped += 1
                continue
            }
            let s = anchor.scale
            let node = DensifyRanchRuntime.makeWasherNode(record, sizeScale: s)
            node.castsShadow = false
            node.position = SCNVector3(
                clamp(record.offset.x * s, anchor.halfExtentX),
                record.offset.y * s,
                clamp(record.offset.z * s, anchor.halfExtentZ)
            )
            bucket(anchor).addChildNode(node)
            summary.washers += 1
        }

        for (anchor, node) in content {
            guard let host = anchors[anchor] else { continue }
            let baked = bake(node)
            baked.name = "openingDensify.\(anchor.rawValue)"
            host.addChildNode(baked)
        }
        return summary
    }

    private static func clamp(_ v: Float, _ limit: Float) -> Float {
        max(-limit, min(limit, v))
    }

    /// Share identical materials and flatten so each anchor draws in a handful of calls.
    private static func bake(_ root: SCNNode) -> SCNNode {
        var shared: [String: SCNMaterial] = [:]
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            if let sphere = geo as? SCNSphere { sphere.segmentCount = 16 }
            if let torus = geo as? SCNTorus {
                torus.ringSegmentCount = 28
                torus.pipeSegmentCount = 12
            }
            guard let mat = geo.firstMaterial else { return }
            let key = materialKey(mat)
            if let existing = shared[key] {
                geo.firstMaterial = existing
            } else {
                shared[key] = mat
            }
        }
        return root.flattenedClone()
    }

    private static func materialKey(_ m: SCNMaterial) -> String {
        [
            describe(m.diffuse.contents),
            describe(m.multiply.contents),
            describe(m.roughness.contents),
            describe(m.metalness.contents),
            m.lightingModel.rawValue,
        ].joined(separator: "|")
    }

    private static func describe(_ contents: Any?) -> String {
        guard let contents else { return "-" }
        if let color = contents as? UIColor {
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            color.getRed(&r, green: &g, blue: &b, alpha: &a)
            return String(format: "%.3f,%.3f,%.3f,%.3f", r, g, b, a)
        }
        if let number = contents as? NSNumber { return number.stringValue }
        return String(describing: ObjectIdentifier(contents as AnyObject))
    }
}

/// Shared heights for the city outside the window (apartment floor y = 0).
enum OpeningCityLayout {
    static let streetY: Float = -12
    static let gardenRoofY: Float = -1.0
    static let terraceRoofY: Float = 14
}

// MARK: - Scene

/// SceneKit NYC apartment for the opening: couch OTS, city outside, pastel-pink phone, opening densify.
final class OpeningApartment3D: ObservableObject {
    let scene = SCNScene()
    let cameraNode = SCNNode()
    private(set) var densifySummary = OpeningDensify3D.Summary()
    private(set) var stage: OpeningStage3D?

    private let look: PlayerLook
    private let farmName: String
    private let cameraRig = SCNNode()
    private let seat = SCNNode()
    private let phoneHolder = SCNNode()
    private let phoneBody = SCNNode()
    private let screenMaterial = SCNMaterial()
    private let phoneGlow = SCNNode()
    private let lampLight = SCNNode()
    private var anchors: [OpeningAnchor: SCNNode] = [:]
    private var headTopY: Float = 1.18

    private lazy var memoryFrames: [UIImage] = (0..<8).map {
        OpeningTextures3D.memoryFrame(phase: CGFloat($0) / 8, warm: false, caption: nil)
    }
    private lazy var hayFrames: [UIImage] = (0..<8).map {
        OpeningTextures3D.memoryFrame(phase: CGFloat($0) / 8, warm: true, caption: "smell of hay…")
    }

    init(look: PlayerLook, farmName: String) {
        self.look = look
        self.farmName = farmName
        buildAtmosphere()
        buildRoom()
        buildFurniture()
        buildCity()
        // Rider (USDZ ~9MB + albedo) attaches after the first frame — see
        // attachRiderAfterFirstFrame. Sync load here froze simctl launch.
        buildPhone()
        buildAnchors()
        buildCamera()
        densifySummary = OpeningDensify3D.Summary()
        // Densify starts from the SCNView appear path — never during App.init / StateObject init.
        setStage(.cityIntro, animated: false)
    }

    private var densifyStarted = false
    private var riderAttached = false

    /// Mount the couch rider after the apartment SCNView has presented once.
    func attachRiderAfterFirstFrame() {
        guard !riderAttached else { return }
        riderAttached = true
        buildRider()
    }

    /// Arm densify after the apartment SCNView is on screen.
    func startDensifyIfNeeded() {
        guard !densifyStarted else { return }
        densifyStarted = true
        DensifyStreamer.shared.armForScene()
        OpeningDensify3D.applyAsync(anchors: anchors) { [weak self] summary in
            guard let self else { return }
            self.densifySummary = summary
            self.objectWillChange.send()
        }
    }

    // MARK: Stage

    func setStage(_ next: OpeningStage3D, animated: Bool) {
        guard next != stage else { return }
        stage = next
        let target = self.pose(for: next)

        phoneBody.removeAction(forKey: "ring")
        phoneBody.eulerAngles = SCNVector3(0, 0, 0)

        SCNTransaction.begin()
        SCNTransaction.animationDuration = animated ? 1.6 : 0
        SCNTransaction.animationTimingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        phoneHolder.position = target.phone
        phoneHolder.look(at: target.phoneFacing)
        cameraRig.position = target.camera
        cameraRig.look(at: target.target)
        if let cam = cameraNode.camera {
            cam.focusDistance = CGFloat(Self.distance(target.camera, target.focus))
            cam.fStop = target.fStop
        }
        lampLight.light?.intensity = target.lampIntensity
        SCNTransaction.commit()

        applyScreen(for: next)
        if next == .ringing {
            let wiggle = SCNAction.sequence([
                SCNAction.rotateBy(x: 0, y: 0, z: 0.09, duration: 0.05),
                SCNAction.rotateBy(x: 0, y: 0, z: -0.18, duration: 0.1),
                SCNAction.rotateBy(x: 0, y: 0, z: 0.09, duration: 0.05),
                SCNAction.wait(duration: 0.5),
            ])
            phoneBody.runAction(SCNAction.repeatForever(wiggle), forKey: "ring")
        }
    }

    private struct Pose {
        var camera: SCNVector3
        var target: SCNVector3
        var phone: SCNVector3
        var phoneFacing: SCNVector3
        var focus: SCNVector3
        var fStop: CGFloat
        var lampIntensity: CGFloat
    }

    private func pose(for stage: OpeningStage3D) -> Pose {
        let s = seat.position
        let h = headTopY
        let hand = SCNVector3(s.x + 0.22, h - 0.40, s.z - 0.36)
        let ear = SCNVector3(s.x + 0.12, h - 0.17, s.z - 0.03)
        let table = SCNVector3(0.22, 0.4505, -0.64)
        let closeFrom = SCNVector3(s.x + 0.95, h + 0.32, s.z + 0.9)
        let window = SCNVector3(-0.2, 1.3, -2.6)

        func close(_ d: Float) -> SCNVector3 { Self.toward(hand, closeFrom, d) }

        switch stage {
        case .cityIntro:
            // Bias into the room so the frame isn't mostly the window/sky plate.
            let cam = SCNVector3(s.x + 0.85, h + 0.28, s.z + 1.55)
            return Pose(camera: cam, target: SCNVector3(0.05, 0.95, -1.2), phone: hand,
                        phoneFacing: cam, focus: hand, fStop: 8, lampIntensity: 24)
        case .memoryVideo, .photosBoth, .photosNow, .photosThen:
            let cam = close(0.34)
            return Pose(camera: cam, target: hand, phone: hand, phoneFacing: cam,
                        focus: hand, fStop: 2.4, lampIntensity: 36)
        case .ninaCue:
            let cam = close(0.29)
            return Pose(camera: cam, target: hand, phone: hand, phoneFacing: cam,
                        focus: hand, fStop: 2.0, lampIntensity: 36)
        case .hayMood:
            let cam = close(0.72)
            return Pose(camera: cam, target: Self.mix(hand, window, 0.3), phone: hand, phoneFacing: cam,
                        focus: hand, fStop: 3.2, lampIntensity: 39)
        case .ringing:
            let cam = SCNVector3(s.x + 0.72, h + 0.32, s.z + 0.95)
            return Pose(camera: cam, target: table, phone: table,
                        phoneFacing: SCNVector3(table.x + 0.25, table.y + 1.0, table.z + 0.55),
                        focus: table, fStop: 3.0, lampIntensity: 45)
        case .connected, .onCall:
            let cam = SCNVector3(s.x + 0.62, h + 0.16, s.z + 1.05)
            return Pose(camera: cam, target: SCNVector3(0.0, h - 0.12, -2.0), phone: ear, phoneFacing: cam,
                        focus: ear, fStop: 3.6, lampIntensity: 50)
        case .packing:
            let cam = SCNVector3(s.x + 0.95, h + 0.35, s.z + 1.6)
            return Pose(camera: cam, target: SCNVector3(0.4, 1.3, -2.6), phone: hand, phoneFacing: cam,
                        focus: window, fStop: 6, lampIntensity: 33)
        }
    }

    private func applyScreen(for stage: OpeningStage3D) {
        switch stage {
        case .cityIntro, .memoryVideo:
            playScreen(memoryFrames, interval: 0.14)
        case .hayMood:
            playScreen(hayFrames, interval: 0.2)
        case .ninaCue:
            playScreen([OpeningTextures3D.memoryFrame(phase: 0.25, warm: false, caption: "“Heels down, sweetheart!”")], interval: 1)
        case .ringing:
            playScreen([OpeningTextures3D.callScreen(connected: false)], interval: 1)
        case .connected, .onCall:
            playScreen([OpeningTextures3D.callScreen(connected: true)], interval: 1)
        case .photosBoth:
            playScreen([OpeningTextures3D.photosScreen(showThen: true, showNow: true, farmName: farmName)], interval: 1)
        case .photosNow:
            playScreen([OpeningTextures3D.photosScreen(showThen: false, showNow: true, farmName: farmName)], interval: 1)
        case .photosThen:
            playScreen([OpeningTextures3D.photosScreen(showThen: true, showNow: false, farmName: farmName)], interval: 1)
        case .packing:
            playScreen([OpeningTextures3D.movingDayScreen(farmName: farmName)], interval: 1)
        }
    }

    private func playScreen(_ frames: [UIImage], interval: TimeInterval) {
        phoneHolder.removeAction(forKey: "screen")
        screenMaterial.diffuse.contents = frames.first
        guard frames.count > 1 else { return }
        var steps: [SCNAction] = []
        for frame in frames {
            steps.append(SCNAction.run { [weak self] _ in
                self?.screenMaterial.diffuse.contents = frame
            })
            steps.append(SCNAction.wait(duration: interval))
        }
        phoneHolder.runAction(SCNAction.repeatForever(SCNAction.sequence(steps)), forKey: "screen")
    }

    // MARK: Build

    private func buildAtmosphere() {
        // Solid muted dawn — never the bright dawnSky plate as background.
        // cityIntro looks out the window; a bright plate fills the frame and reads as blowout.
        scene.background.contents = UIColor(red: 0.42, green: 0.48, blue: 0.62, alpha: 1)
        scene.lightingEnvironment.contents = nil
        scene.lightingEnvironment.intensity = 0.02
        scene.fogStartDistance = 80
        scene.fogEndDistance = 380
        scene.fogColor = UIColor(red: 0.55, green: 0.58, blue: 0.68, alpha: 1)

        let sun = SCNNode()
        sun.name = "openingSun"
        sun.light = SCNLight()
        sun.light?.type = .directional
        sun.light?.color = UIColor(red: 1.0, green: 0.88, blue: 0.72, alpha: 1)
        // 46316575701: OpeningDimLights (×0.1) cleared blowout; ship ~0.15× prior intensities.
        sun.light?.intensity = 21
        // Simulators advertise Apple2 Metal limits (max 2D texture 8192). Deferred
        // shadows over the city AABB have aborted launch with MTLTextureDescriptor
        // sizes like 9145×45059. Keep soft contact shadows off; fill lights carry the room.
        sun.light?.castsShadow = false
        sun.position = SCNVector3(-4, 7, -14)
        scene.rootNode.addChildNode(sun)
        sun.look(at: SCNVector3(0, 0.4, 0))

        let ambient = SCNNode()
        ambient.light = SCNLight()
        ambient.light?.type = .ambient
        ambient.light?.color = UIColor(red: 0.55, green: 0.58, blue: 0.68, alpha: 1)
        ambient.light?.intensity = 5
        scene.rootNode.addChildNode(ambient)

        let windowFill = SCNNode()
        windowFill.light = SCNLight()
        windowFill.light?.type = .omni
        windowFill.light?.color = UIColor(red: 0.78, green: 0.86, blue: 1.0, alpha: 1)
        windowFill.light?.intensity = 7
        windowFill.light?.attenuationStartDistance = 0.5
        windowFill.light?.attenuationEndDistance = 6.5
        windowFill.position = SCNVector3(0, 1.7, -2.1)
        scene.rootNode.addChildNode(windowFill)

        let bounce = SCNNode()
        bounce.light = SCNLight()
        bounce.light?.type = .omni
        bounce.light?.color = RanchPalette.htWarmBounce
        bounce.light?.intensity = 3
        bounce.light?.attenuationStartDistance = 0.5
        bounce.light?.attenuationEndDistance = 5
        bounce.position = SCNVector3(0.5, 0.25, -0.6)
        scene.rootNode.addChildNode(bounce)
    }

    private func buildRoom() {
        let root = scene.rootNode
        let plaster = Materials3D.matte(
            UIColor(red: 0.78, green: 0.74, blue: 0.68, alpha: 1),
            roughness: 0.94,
            map: TextureFactory3D.fabricNoise(base: UIColor(red: 0.78, green: 0.74, blue: 0.68, alpha: 1))
        )
        let trim = Materials3D.satin(UIColor(red: 0.82, green: 0.80, blue: 0.76, alpha: 1), roughness: 0.55)
        let floorMat = Materials3D.wood(RanchPalette.woodLight)
        floorMat.diffuse.wrapS = .repeat
        floorMat.diffuse.wrapT = .repeat
        floorMat.diffuse.contentsTransform = SCNMatrix4MakeScale(5, 5, 1)
        floorMat.roughness.contents = NSNumber(value: 0.62)

        root.addChildNode(box(6, 0.04, 5.2, at: SCNVector3(0, -0.02, 0), floorMat, name: "aptFloor"))
        root.addChildNode(box(6, 0.04, 5.2, at: SCNVector3(0, 2.92, 0), plaster, name: "aptCeiling"))
        root.addChildNode(box(0.1, 2.9, 5.2, at: SCNVector3(-3.05, 1.45, 0), plaster, name: "aptWallLeft"))
        root.addChildNode(box(0.1, 2.9, 5.2, at: SCNVector3(3.05, 1.45, 0), plaster, name: "aptWallRight"))
        root.addChildNode(box(6, 2.9, 0.1, at: SCNVector3(0, 1.45, 2.65), plaster, name: "aptWallBack"))

        // Window wall with a 4 m × 1.8 m opening.
        let wz: Float = -2.725
        root.addChildNode(box(6, 0.8, 0.25, at: SCNVector3(0, 0.4, wz), plaster, name: "aptWallWindowLow"))
        root.addChildNode(box(6, 0.32, 0.25, at: SCNVector3(0, 2.76, wz), plaster, name: "aptWallWindowHigh"))
        root.addChildNode(box(1, 1.8, 0.25, at: SCNVector3(-2.5, 1.7, wz), plaster, name: "aptWallWindowL"))
        root.addChildNode(box(1, 1.8, 0.25, at: SCNVector3(2.5, 1.7, wz), plaster, name: "aptWallWindowR"))
        root.addChildNode(box(6, 0.12, 0.02, at: SCNVector3(0, 0.06, -2.59), trim, name: "aptBaseboard"))

        for x: Float in [-2.0, -0.67, 0.67, 2.0] {
            root.addChildNode(box(0.06, 1.8, 0.08, at: SCNVector3(x, 1.7, -2.68), trim, name: "aptMullion"))
        }
        for y: Float in [0.8, 1.75, 2.6] {
            root.addChildNode(box(4.06, 0.06, 0.08, at: SCNVector3(0, y, -2.68), trim, name: "aptSash"))
        }
        root.addChildNode(box(4.3, 0.05, 0.3, at: SCNVector3(0, 0.81, -2.47), trim, name: "aptSill"))

        let glass = SCNMaterial()
        glass.lightingModel = .physicallyBased
        glass.diffuse.contents = UIColor(red: 0.85, green: 0.92, blue: 0.98, alpha: 1)
        glass.roughness.contents = NSNumber(value: 0.04)
        glass.metalness.contents = NSNumber(value: 0.0)
        glass.transparency = 0.08
        glass.isDoubleSided = true
        glass.writesToDepthBuffer = false
        let pane = SCNNode(geometry: SCNPlane(width: 4, height: 1.8))
        pane.geometry?.firstMaterial = glass
        pane.position = SCNVector3(0, 1.7, -2.7)
        pane.castsShadow = false
        pane.name = "aptGlass"
        root.addChildNode(pane)

        // Linen curtains gathered at both sides of the window.
        let linen = Materials3D.fabric(UIColor(red: 0.86, green: 0.82, blue: 0.74, alpha: 1))
        for side: Float in [-1, 1] {
            for k in 0..<6 {
                let fold = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.35))
                fold.geometry?.firstMaterial = linen
                fold.position = SCNVector3(side * (2.12 + Float(k) * 0.085), 1.5, -2.5 + Float(k % 2) * 0.04)
                fold.name = "aptCurtain"
                root.addChildNode(fold)
            }
        }
        let rod = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 5.0))
        rod.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.20, green: 0.18, blue: 0.16, alpha: 1), roughness: 0.4, metalness: 0.6)
        rod.eulerAngles.z = .pi / 2
        rod.position = SCNVector3(0, 2.7, -2.48)
        root.addChildNode(rod)
    }

    private func buildFurniture() {
        let root = scene.rootNode
        let wood = Materials3D.wood(RanchPalette.wood)
        let couchFabric = Materials3D.fabric(UIColor(red: 0.47, green: 0.52, blue: 0.48, alpha: 1))
        let terracotta = Materials3D.matte(UIColor(red: 0.70, green: 0.40, blue: 0.28, alpha: 1), roughness: 0.9)

        // Rug.
        let rugMat = Materials3D.fabric(UIColor(red: 0.70, green: 0.62, blue: 0.50, alpha: 1))
        rugMat.diffuse.contents = TextureFactory3D.plaid(
            base: UIColor(red: 0.66, green: 0.56, blue: 0.44, alpha: 1),
            stripe: UIColor(red: 0.88, green: 0.84, blue: 0.74, alpha: 1)
        )
        root.addChildNode(box(2.6, 0.012, 1.9, at: SCNVector3(0, 0.006, -0.45), rugMat, name: "aptRug"))

        // Coffee table + props (childhood pink helmet, mug, paperbacks).
        root.addChildNode(box(1.1, 0.05, 0.55, at: SCNVector3(0, 0.42, -0.75), wood, chamfer: 0.012, name: "aptCoffeeTable"))
        for (x, z) in [(-0.5, -0.98), (0.5, -0.98), (-0.5, -0.52), (0.5, -0.52)] as [(Float, Float)] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.022, height: 0.4))
            leg.geometry?.firstMaterial = wood
            leg.position = SCNVector3(x, 0.2, z)
            root.addChildNode(leg)
        }
        let helmetPink = Materials3D.satin(UIColor(red: 0.95, green: 0.70, blue: 0.78, alpha: 1), roughness: 0.5)
        let helmet = SCNNode(geometry: SCNSphere(radius: 0.1))
        helmet.geometry?.firstMaterial = helmetPink
        helmet.scale = SCNVector3(1, 0.72, 1.15)
        helmet.position = SCNVector3(-0.32, 0.47, -0.8)
        helmet.name = "aptChildHelmet"
        root.addChildNode(helmet)
        let peak = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.01))
        peak.geometry?.firstMaterial = helmetPink
        peak.scale = SCNVector3(1, 1, 0.6)
        peak.position = SCNVector3(-0.32, 0.455, -0.69)
        root.addChildNode(peak)
        let mug = SCNNode(geometry: SCNTube(innerRadius: 0.036, outerRadius: 0.042, height: 0.09))
        mug.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
        mug.position = SCNVector3(0.38, 0.49, -0.86)
        root.addChildNode(mug)
        let bookColors: [UIColor] = [
            UIColor(red: 0.30, green: 0.40, blue: 0.52, alpha: 1),
            UIColor(red: 0.62, green: 0.30, blue: 0.24, alpha: 1),
            UIColor(red: 0.80, green: 0.74, blue: 0.58, alpha: 1),
        ]
        for (i, color) in bookColors.enumerated() {
            let book = box(0.2, 0.03, 0.14, at: SCNVector3(0.05, 0.46 + Float(i) * 0.03, -0.92), Materials3D.matte(color), chamfer: 0.004)
            book.eulerAngles.y = Float(i) * 0.18 - 0.2
            root.addChildNode(book)
        }

        // Couch (faces the window).
        root.addChildNode(box(2.1, 0.32, 0.92, at: SCNVector3(0, 0.2, 0.55), couchFabric, chamfer: 0.04, name: "aptCouchBase"))
        for x: Float in [-0.5, 0.5] {
            root.addChildNode(box(0.98, 0.14, 0.82, at: SCNVector3(x, 0.42, 0.5), couchFabric, chamfer: 0.06, name: "aptCouchCushion"))
        }
        root.addChildNode(box(2.1, 0.56, 0.24, at: SCNVector3(0, 0.66, 0.95), couchFabric, chamfer: 0.09, name: "aptCouchBack"))
        for x: Float in [-1.12, 1.12] {
            root.addChildNode(box(0.22, 0.64, 0.94, at: SCNVector3(x, 0.32, 0.55), couchFabric, chamfer: 0.08, name: "aptCouchArm"))
        }
        let pillow = box(0.42, 0.38, 0.14, at: SCNVector3(-0.78, 0.66, 0.78), Materials3D.fabric(UIColor(red: 0.82, green: 0.70, blue: 0.48, alpha: 1)), chamfer: 0.06, name: "aptPillow")
        pillow.eulerAngles = SCNVector3(-0.25, 0.2, 0.12)
        root.addChildNode(pillow)
        let quilt = Materials3D.fabric(UIColor(red: 0.55, green: 0.30, blue: 0.26, alpha: 1))
        quilt.diffuse.contents = TextureFactory3D.plaid(
            base: UIColor(red: 0.55, green: 0.30, blue: 0.26, alpha: 1),
            stripe: UIColor(red: 0.90, green: 0.84, blue: 0.72, alpha: 1)
        )
        root.addChildNode(box(0.26, 0.05, 0.7, at: SCNVector3(-1.12, 0.66, 0.5), quilt, chamfer: 0.02, name: "aptQuilt"))

        // Side table + floor lamp.
        let sideTop = SCNNode(geometry: SCNCylinder(radius: 0.26, height: 0.03))
        sideTop.geometry?.firstMaterial = wood
        sideTop.position = SCNVector3(1.35, 0.605, 0.5)
        root.addChildNode(sideTop)
        let sideLeg = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.6))
        sideLeg.geometry?.firstMaterial = wood
        sideLeg.position = SCNVector3(1.35, 0.3, 0.5)
        root.addChildNode(sideLeg)

        let brass = Materials3D.satin(UIColor(red: 0.62, green: 0.50, blue: 0.30, alpha: 1), roughness: 0.35, metalness: 0.7)
        let lampBase = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.03))
        lampBase.geometry?.firstMaterial = brass
        lampBase.position = SCNVector3(-1.6, 0.015, 0.95)
        root.addChildNode(lampBase)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.014, height: 1.55))
        pole.geometry?.firstMaterial = brass
        pole.position = SCNVector3(-1.6, 0.8, 0.95)
        root.addChildNode(pole)
        let shadeMat = Materials3D.fabric(UIColor(red: 0.96, green: 0.90, blue: 0.78, alpha: 1))
        shadeMat.emission.contents = UIColor(red: 0.55, green: 0.40, blue: 0.22, alpha: 1)
        shadeMat.isDoubleSided = true
        let shade = SCNNode(geometry: SCNCone(topRadius: 0.13, bottomRadius: 0.21, height: 0.28))
        shade.geometry?.firstMaterial = shadeMat
        shade.position = SCNVector3(-1.6, 1.62, 0.95)
        shade.castsShadow = false
        root.addChildNode(shade)
        lampLight.light = SCNLight()
        lampLight.light?.type = .omni
        lampLight.light?.color = UIColor(red: 1.0, green: 0.80, blue: 0.56, alpha: 1)
        lampLight.light?.intensity = 36
        lampLight.light?.attenuationStartDistance = 0.3
        lampLight.light?.attenuationEndDistance = 5.5
        lampLight.position = SCNVector3(-1.6, 1.55, 0.95)
        root.addChildNode(lampLight)

        // Floor corner planter (densify fills the foliage).
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.36))
        pot.geometry?.firstMaterial = terracotta
        pot.position = SCNVector3(-2.45, 0.18, -2.05)
        root.addChildNode(pot)
        // Sill planter boxes.
        for x: Float in [-1.1, 1.1] {
            root.addChildNode(box(0.9, 0.12, 0.17, at: SCNVector3(x, 0.895, -2.47), terracotta, chamfer: 0.01, name: "aptSillPlanter"))
        }

        // Left wall: shelf, framed THEN barn photo, clock.
        root.addChildNode(box(0.22, 0.03, 1.3, at: SCNVector3(-2.89, 1.2, -0.6), wood, name: "aptShelf"))
        let frame = box(0.03, 0.46, 0.6, at: SCNVector3(-2.985, 1.68, -0.6), wood, name: "aptFrame")
        root.addChildNode(frame)
        let photo = SCNNode(geometry: SCNPlane(width: 0.52, height: 0.38))
        let photoMat = SCNMaterial()
        photoMat.lightingModel = .physicallyBased
        photoMat.diffuse.contents = OpeningTextures3D.farmPhoto(weathered: false)
        photoMat.roughness.contents = NSNumber(value: 0.4)
        photo.geometry?.firstMaterial = photoMat
        photo.eulerAngles.y = .pi / 2
        photo.position = SCNVector3(-2.965, 1.68, -0.6)
        root.addChildNode(photo)
        let clock = SCNNode(geometry: SCNCylinder(radius: 0.17, height: 0.03))
        let clockMat = Materials3D.satin(RanchPalette.cream, roughness: 0.4)
        clock.geometry?.materials = [clockMat, Materials3D.satin(RanchPalette.cream, roughness: 0.4, map: TextureFactory3D.clockFace), clockMat]
        clock.eulerAngles.z = -.pi / 2
        clock.position = SCNVector3(-2.985, 2.25, 0.6)
        root.addChildNode(clock)

        // Kitchenette on the right.
        root.addChildNode(box(0.62, 0.9, 1.7, at: SCNVector3(2.72, 0.45, 1.0), Materials3D.satin(UIColor(red: 0.36, green: 0.42, blue: 0.40, alpha: 1), roughness: 0.6), name: "aptCabinet"))
        root.addChildNode(box(0.66, 0.04, 1.74, at: SCNVector3(2.72, 0.92, 1.0), Materials3D.satin(UIColor(red: 0.88, green: 0.86, blue: 0.82, alpha: 1), roughness: 0.3), name: "aptCounter"))
        root.addChildNode(box(0.7, 1.85, 0.7, at: SCNVector3(2.68, 0.925, 2.2), Materials3D.satin(UIColor(red: 0.90, green: 0.90, blue: 0.88, alpha: 1), roughness: 0.32, metalness: 0.1), chamfer: 0.03, name: "aptFridge"))

        // Fire escape outside the window.
        let iron = Materials3D.satin(UIColor(red: 0.12, green: 0.12, blue: 0.12, alpha: 1), roughness: 0.55, metalness: 0.6)
        root.addChildNode(box(2.5, 0.03, 0.95, at: SCNVector3(0.9, 0.62, -3.3), iron, name: "aptFireEscape"))
        root.addChildNode(box(2.5, 0.025, 0.025, at: SCNVector3(0.9, 1.6, -3.76), iron, name: "aptFireEscapeRail"))
        for i in 0..<11 {
            root.addChildNode(box(0.018, 0.98, 0.018, at: SCNVector3(-0.35 + Float(i) * 0.25, 1.11, -3.76), iron, name: "aptFireEscapeBar"))
        }
    }

    private func buildCity() {
        let root = scene.rootNode
        var rng = OpeningRNG(seed: 0x4E59_4331)
        let street = OpeningCityLayout.streetY

        let asphalt = Materials3D.matte(UIColor(red: 0.30, green: 0.30, blue: 0.32, alpha: 1), roughness: 0.95)
        // Keep the city AABB modest — oversized ground planes inflate SceneKit/Metal buffers on sim.
        root.addChildNode(box(180, 0.1, 220, at: SCNVector3(0, street - 0.05, -90), asphalt, name: "cityStreet"))
        let sidewalk = Materials3D.stonePaver()
        root.addChildNode(box(120, 0.2, 4, at: SCNVector3(0, street + 0.1, -28), sidewalk, name: "citySidewalk"))
        // Our own building's facade below the window.
        let brick = OpeningTextures3D.facadeMaterial(kind: .brownstone, width: 30, height: 12)
        root.addChildNode(box(30, 12, 0.3, at: SCNVector3(0, street / 2, -2.95), brick, name: "cityOwnFacade"))

        // Brownstone row across the avenue (roof garden on the one in front of the window).
        var x: Float = -40
        while x < 40 {
            let w: Float = 6 + rng.next() * 4
            let cx = x + w / 2
            let isGarden = abs(cx - OpeningAnchor.rooftopGarden.origin.x) < w / 2
            let roof: Float = isGarden ? OpeningCityLayout.gardenRoofY : (-2.5 + rng.next() * 5.5)
            let h = roof - street
            let kind: OpeningTextures3D.FacadeKind = rng.next() < 0.55 ? .brownstone : .limestone
            let bldg = cityBlock(width: w - 0.15, height: h, depth: 12, kind: kind, detailed: true)
            bldg.position = SCNVector3(cx, street + h / 2, -36)
            root.addChildNode(bldg)
            let cornice = box(w - 0.1, 0.35, 0.5, at: SCNVector3(cx, roof - 0.18, -29.85),
                              Materials3D.matte(UIColor(red: 0.42, green: 0.36, blue: 0.32, alpha: 1)), name: "cityCornice")
            root.addChildNode(cornice)
            if !isGarden && rng.next() < 0.3 {
                root.addChildNode(waterTower(at: SCNVector3(cx + (rng.next() - 0.5) * 2, roof, -37)))
            }
            x += w
        }

        // Mid-rise row; the terrace building's podium roof hosts `skylineTerrace`.
        x = -48
        while x < 48 {
            let w: Float = 12 + rng.next() * 8
            let cx = x + w / 2
            let isTerrace = abs(cx - OpeningAnchor.skylineTerrace.origin.x) < w / 2
            if isTerrace {
                let podiumH = OpeningCityLayout.terraceRoofY - street
                let podium = cityBlock(width: w, height: podiumH, depth: 22, kind: .limestone, detailed: true)
                podium.position = SCNVector3(cx, street + podiumH / 2, -72)
                root.addChildNode(podium)
                let towerH: Float = 48
                let tower = cityBlock(width: w * 0.7, height: towerH, depth: 12, kind: .glass, detailed: true)
                tower.position = SCNVector3(cx, street + towerH / 2, -78)
                root.addChildNode(tower)
            } else {
                let h: Float = 20 + rng.next() * 28
                let bldg = cityBlock(width: w - 0.3, height: h, depth: 18, kind: rng.next() < 0.5 ? .limestone : .glass, detailed: true)
                bldg.position = SCNVector3(cx, street + h / 2, -70 - rng.next() * 6)
                root.addChildNode(bldg)
            }
            x += w
        }

        // Far Manhattan skyline — solid colors only (no tiled facade UV bake).
        for _ in 0..<18 {
            let w: Float = 12 + rng.next() * 14
            let h: Float = 40 + rng.next() * 70
            let bldg = cityBlock(width: w, height: h, depth: w, kind: rng.next() < 0.6 ? .glass : .limestone, detailed: false)
            bldg.position = SCNVector3(-120 + rng.next() * 240, street + h / 2, -110 - rng.next() * 80)
            root.addChildNode(bldg)
        }
    }

    private func cityBlock(width: Float, height: Float, depth: Float, kind: OpeningTextures3D.FacadeKind, detailed: Bool) -> SCNNode {
        let geo = SCNBox(width: CGFloat(width), height: CGFloat(height), length: CGFloat(depth), chamferRadius: 0)
        let roof = Materials3D.matte(UIColor(red: 0.36, green: 0.35, blue: 0.36, alpha: 1), roughness: 0.95)
        if detailed {
            let front = OpeningTextures3D.facadeMaterial(kind: kind, width: width, height: height)
            let side = OpeningTextures3D.facadeMaterial(kind: kind, width: depth, height: height)
            geo.materials = [front, side, front, side, roof, roof]
        } else {
            let flat = OpeningTextures3D.facadeFlat(kind: kind)
            geo.materials = [flat, flat, flat, flat, roof, roof]
        }
        let node = SCNNode(geometry: geo)
        node.name = "cityBuilding"
        node.castsShadow = false
        return node
    }

    private func waterTower(at base: SCNVector3) -> SCNNode {
        let node = SCNNode()
        node.position = base
        let woodMat = Materials3D.wood(UIColor(red: 0.48, green: 0.36, blue: 0.26, alpha: 1))
        let tank = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 2.4))
        tank.geometry?.firstMaterial = woodMat
        tank.position = SCNVector3(0, 3.4, 0)
        node.addChildNode(tank)
        let cap = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.3, height: 1.0))
        cap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.24, blue: 0.24, alpha: 1))
        cap.position = SCNVector3(0, 5.1, 0)
        node.addChildNode(cap)
        let steel = Materials3D.satin(UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1), roughness: 0.6, metalness: 0.5)
        for (lx, lz) in [(-0.8, -0.8), (0.8, -0.8), (-0.8, 0.8), (0.8, 0.8)] as [(Float, Float)] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.2))
            leg.geometry?.firstMaterial = steel
            leg.position = SCNVector3(lx, 1.1, lz)
            node.addChildNode(leg)
        }
        node.name = "cityWaterTower"
        return node
    }

    private func buildRider() {
        let rider = Rider3DNode(look: look)
        seat.name = "openingSeat"
        seat.position = SCNVector3(0, 0.52, 0.52)
        seat.eulerAngles.y = .pi
        seat.addChildNode(rider)
        scene.rootNode.addChildNode(seat)
        HorseTalesLook3D.attachCharacterRim(to: seat)
        // DimLights matrix left htCharRim at 220 (attached after diag) — keep rim mild indoors.
        if let rim = seat.childNode(withName: "htCharRim", recursively: false) {
            rim.light?.intensity = 33
        }

        // Rider USDZ attaches on the next main turn — polish/hide after that.
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            HorseTalesLook3D.polishCharacterMaterials(on: rider)
            HorseTalesLook3D.polishRiderFabric(on: rider)
            HorseTalesRiderLook3D.apply(on: rider, look: self.look)
            // Indoors on the couch: no riding helmet or saddle gap pad.
            rider.enumerateChildNodes { node, _ in
                let name = node.name ?? ""
                if name == "htHelmetAccent" || name == "helmetAccent" || name == "htSeatGapFill" {
                    node.isHidden = true
                }
                if name == "hairRoot" {
                    for child in node.childNodes where child.geometry is SCNCylinder {
                        child.isHidden = true
                    }
                }
            }
            let (_, maxB) = self.seat.boundingBox
            let top = self.seat.position.y + maxB.y
            self.headTopY = (top.isFinite && top > 0.95 && top < 1.5) ? top : 1.18
        }
    }

    private func buildPhone() {
        phoneHolder.name = "openingPhone"
        let pink = Materials3D.satin(UIColor(red: 0.96, green: 0.72, blue: 0.80, alpha: 1), roughness: 0.68, metalness: 0.0)
        phoneBody.geometry = SCNBox(width: 0.078, height: 0.162, length: 0.012, chamferRadius: 0.006)
        phoneBody.geometry?.firstMaterial = pink
        phoneHolder.addChildNode(phoneBody)

        screenMaterial.lightingModel = .constant
        screenMaterial.diffuse.contents = UIColor.black
        let screen = SCNNode(geometry: SCNPlane(width: 0.07, height: 0.152))
        (screen.geometry as? SCNPlane)?.cornerRadius = 0.006
        screen.geometry?.firstMaterial = screenMaterial
        screen.eulerAngles.y = .pi
        screen.position = SCNVector3(0, 0, -0.0062)
        screen.castsShadow = false
        screen.name = "openingPhoneScreen"
        phoneBody.addChildNode(screen)

        let bump = SCNNode(geometry: SCNBox(width: 0.028, height: 0.028, length: 0.004, chamferRadius: 0.006))
        bump.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.90, green: 0.62, blue: 0.72, alpha: 1), roughness: 0.5)
        bump.position = SCNVector3(-0.018, 0.058, 0.007)
        phoneBody.addChildNode(bump)

        phoneGlow.light = SCNLight()
        phoneGlow.light?.type = .omni
        phoneGlow.light?.color = UIColor(red: 0.92, green: 0.92, blue: 1.0, alpha: 1)
        phoneGlow.light?.intensity = 5
        phoneGlow.light?.attenuationStartDistance = 0
        phoneGlow.light?.attenuationEndDistance = 0.8
        phoneGlow.position = SCNVector3(0, 0, -0.08)
        phoneHolder.addChildNode(phoneGlow)

        scene.rootNode.addChildNode(phoneHolder)
    }

    private func buildAnchors() {
        for anchor in OpeningAnchor.allCases {
            let node = SCNNode()
            node.name = "openingAnchor.\(anchor.rawValue)"
            node.position = anchor.origin
            scene.rootNode.addChildNode(node)
            anchors[anchor] = node
        }
    }

    private func buildCamera() {
        cameraNode.camera = SCNCamera()
        HorseTalesLook3D.tuneCamera(cameraNode)
        if let cam = cameraNode.camera {
            cam.fieldOfView = 50
            cam.zNear = 0.05
            cam.zFar = 600
            cam.wantsHDR = false
            cam.wantsExposureAdaptation = false
            cam.exposureOffset = -1.6
            cam.wantsDepthOfField = false
            cam.bloomIntensity = 0
            cam.vignettingIntensity = 0.18
            cam.saturation = 0.95
            cam.contrast = 1.05
        }
        cameraRig.name = "openingCameraRig"
        cameraRig.addChildNode(cameraNode)
        scene.rootNode.addChildNode(cameraRig)
        let sway = SCNAction.sequence([
            SCNAction.moveBy(x: 0.006, y: 0.004, z: 0, duration: 2.2),
            SCNAction.moveBy(x: -0.006, y: -0.004, z: 0, duration: 2.2),
        ])
        sway.timingMode = .easeInEaseOut
        cameraNode.runAction(SCNAction.repeatForever(sway), forKey: "handheld")
    }

    // MARK: Helpers

    private func box(
        _ w: Float, _ h: Float, _ l: Float,
        at position: SCNVector3,
        _ material: SCNMaterial,
        chamfer: Float = 0,
        name: String? = nil
    ) -> SCNNode {
        let node = SCNNode(geometry: SCNBox(width: CGFloat(w), height: CGFloat(h), length: CGFloat(l), chamferRadius: CGFloat(chamfer)))
        node.geometry?.firstMaterial = material
        node.position = position
        node.name = name
        return node
    }

    private static func distance(_ a: SCNVector3, _ b: SCNVector3) -> Float {
        let dx = a.x - b.x, dy = a.y - b.y, dz = a.z - b.z
        return (dx * dx + dy * dy + dz * dz).squareRoot()
    }

    private static func toward(_ from: SCNVector3, _ to: SCNVector3, _ d: Float) -> SCNVector3 {
        let len = max(distance(from, to), 0.0001)
        let k = d / len
        return SCNVector3(from.x + (to.x - from.x) * k, from.y + (to.y - from.y) * k, from.z + (to.z - from.z) * k)
    }

    private static func mix(_ a: SCNVector3, _ b: SCNVector3, _ t: Float) -> SCNVector3 {
        SCNVector3(a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t, a.z + (b.z - a.z) * t)
    }
}

/// Deterministic layout randomness for the skyline.
struct OpeningRNG {
    private var state: UInt32

    init(seed: UInt32) { state = seed == 0 ? 1 : seed }

    /// Uniform in [0, 1).
    mutating func next() -> Float {
        state ^= state << 13
        state ^= state >> 17
        state ^= state << 5
        return Float(state % 10_000) / 10_000
    }
}

/// SwiftUI host for `OpeningApartment3D` (touches pass through to the opening overlays).
struct OpeningApartment3DView: UIViewRepresentable {
    let apartment: OpeningApartment3D

    final class Coordinator: NSObject, SCNSceneRendererDelegate {
        var marked = false
        func markReady() {
            guard !marked else { return }
            marked = true
            SimReadyMarker.mark("opening")
        }
        func renderer(_ renderer: SCNSceneRenderer, didRenderScene scene: SCNScene, atTime time: TimeInterval) {
            guard !marked else { return }
            if renderer.pointOfView == nil { return }
            markReady()
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        view.scene = apartment.scene
        view.pointOfView = apartment.cameraNode
        view.delegate = context.coordinator
        view.backgroundColor = UIColor(red: 0.10, green: 0.10, blue: 0.18, alpha: 1)
        // Avoid MSAA on first present — simulator Metal has aborted opening launch.
        view.antialiasingMode = .none
        view.preferredFramesPerSecond = 30
        view.rendersContinuously = true
        // Rider + densify after first present — keep didFinishLaunching / first frame light.
        DispatchQueue.main.async {
            SimDiagGate.applyOpeningDiagnostics(to: apartment.scene, camera: apartment.cameraNode)
            apartment.attachRiderAfterFirstFrame()
            apartment.startDensifyIfNeeded()
            SimDiagDump.dumpOpening(scene: apartment.scene, camera: apartment.cameraNode)
        }
        // Ready marker only from didRenderScene — never a timed fallback (masks freezes).
        view.isPlaying = true
        view.allowsCameraControl = false
        view.autoenablesDefaultLighting = false
        view.isUserInteractionEnabled = false
        return view
    }

    func updateUIView(_ uiView: SCNView, context: Context) {
        uiView.pointOfView = apartment.cameraNode
    }
}

// MARK: - Textures

/// Procedural screen, photo, sky and facade images for the opening apartment.
enum OpeningTextures3D {
    enum FacadeKind {
        case brownstone
        case limestone
        case glass
    }

    static let screenSize = CGSize(width: 390, height: 844)

    static let dawnSky: UIImage = {
        let size = CGSize(width: 512, height: 512)
        return OpeningTextures3D.render(size) { c in
            OpeningTextures3D.gradient(c, rect: CGRect(origin: .zero, size: size), colors: [
                UIColor(red: 0.28, green: 0.40, blue: 0.68, alpha: 1),
                UIColor(red: 0.62, green: 0.64, blue: 0.80, alpha: 1),
                UIColor(red: 0.96, green: 0.76, blue: 0.66, alpha: 1),
                UIColor(red: 1.0, green: 0.86, blue: 0.64, alpha: 1),
            ], locations: [0, 0.38, 0.72, 1])
        }
    }()

    private static var facadeCache: [String: (UIImage, UIImage)] = [:]

    static func facadeMaterial(kind: FacadeKind, width: Float, height: Float) -> SCNMaterial {
        let (albedo, glow) = facadeImages(kind)
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = albedo
        m.emission.contents = glow
        m.emission.intensity = 0.02
        m.roughness.contents = NSNumber(value: kind == .glass ? 0.3 : 0.9)
        m.metalness.contents = NSNumber(value: kind == .glass ? 0.25 : 0.0)
        // One texture tile = 4 × 4 windows ≈ 12 m × 12 m. Cap UV scale so SceneKit
        // never expands a unique unwrap past Metal's simulator 8192 limit.
        let sx = min(6, max(1, width / 12))
        let sy = min(6, max(1, height / 12))
        let t = SCNMatrix4MakeScale(sx, sy, 1)
        for prop in [m.diffuse, m.emission] {
            prop.wrapS = .repeat
            prop.wrapT = .repeat
            prop.contentsTransform = t
        }
        return m
    }

    /// Distant skyline fill — no tiled albedo (avoids large UV unwraps).
    static func facadeFlat(kind: FacadeKind) -> SCNMaterial {
        let color: UIColor
        switch kind {
        case .brownstone: color = UIColor(red: 0.50, green: 0.33, blue: 0.26, alpha: 1)
        case .limestone: color = UIColor(red: 0.78, green: 0.73, blue: 0.64, alpha: 1)
        case .glass: color = UIColor(red: 0.42, green: 0.52, blue: 0.62, alpha: 1)
        }
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = color
        m.roughness.contents = NSNumber(value: kind == .glass ? 0.3 : 0.9)
        m.metalness.contents = NSNumber(value: kind == .glass ? 0.25 : 0.0)
        return m
    }

    private static func facadeImages(_ kind: FacadeKind) -> (UIImage, UIImage) {
        let key = "\(kind)"
        if let cached = facadeCache[key] { return cached }
        let size = CGSize(width: 256, height: 256)
        let base: UIColor
        let pane: UIColor
        switch kind {
        case .brownstone:
            base = UIColor(red: 0.50, green: 0.33, blue: 0.26, alpha: 1)
            pane = UIColor(red: 0.20, green: 0.22, blue: 0.27, alpha: 1)
        case .limestone:
            base = UIColor(red: 0.78, green: 0.73, blue: 0.64, alpha: 1)
            pane = UIColor(red: 0.24, green: 0.27, blue: 0.32, alpha: 1)
        case .glass:
            base = UIColor(red: 0.42, green: 0.52, blue: 0.62, alpha: 1)
            pane = UIColor(red: 0.30, green: 0.40, blue: 0.52, alpha: 1)
        }
        var rng = OpeningRNG(seed: kind == .glass ? 77 : (kind == .limestone ? 41 : 19))
        var lit: [CGRect] = []
        let albedo = render(size) { c in
            base.setFill()
            c.fill(CGRect(origin: .zero, size: size))
            for i in 0..<220 {
                let shade = CGFloat(rng.next()) * 0.08
                UIColor(white: 0, alpha: shade).setFill()
                c.fill(CGRect(x: CGFloat(i * 37 % 256), y: CGFloat(i * 53 % 256), width: 12, height: 3))
            }
            for row in 0..<4 {
                for col in 0..<4 {
                    let r: CGRect
                    if kind == .glass {
                        r = CGRect(x: CGFloat(col) * 64 + 2, y: CGFloat(row) * 64 + 4, width: 60, height: 52)
                    } else {
                        r = CGRect(x: CGFloat(col) * 64 + 18, y: CGFloat(row) * 64 + 12, width: 28, height: 42)
                        UIColor(white: 0.92, alpha: 0.5).setFill()
                        c.fill(r.insetBy(dx: -3, dy: -3))
                    }
                    pane.setFill()
                    c.fill(r)
                    if rng.next() < 0.28 { lit.append(r) }
                }
            }
        }
        let glow = render(size) { c in
            UIColor.black.setFill()
            c.fill(CGRect(origin: .zero, size: size))
            for r in lit {
                UIColor(red: 1.0, green: 0.82, blue: 0.55, alpha: 1).setFill()
                c.fill(r.insetBy(dx: 2, dy: 2))
            }
        }
        facadeCache[key] = (albedo, glow)
        return (albedo, glow)
    }

    /// Age-5 lesson clip at Nina's farm; `phase` ∈ [0, 1) walks the lesson horse along the rail.
    static func memoryFrame(phase: CGFloat, warm: Bool, caption: String?) -> UIImage {
        let size = screenSize
        return render(size) { c in
            UIColor.black.setFill()
            c.fill(CGRect(origin: .zero, size: size))
            let video = CGRect(x: 0, y: 190, width: size.width, height: 400)
            c.saveGState()
            c.clip(to: video)
            drawFarm(c, rect: video, weathered: false, phase: phase, kid: true)
            if warm {
                UIColor(red: 1.0, green: 0.78, blue: 0.45, alpha: 0.22).setFill()
                c.fill(video)
            }
            c.restoreGState()
            text("AGE 5 · NINA'S FARM", at: CGPoint(x: 24, y: 140), size: 20, weight: .bold, color: .white)
            text("Lesson with Nina · summer", at: CGPoint(x: 24, y: 166), size: 15, weight: .medium, color: UIColor(white: 1, alpha: 0.7))
            UIColor(white: 1, alpha: 0.25).setFill()
            c.fill(CGRect(x: 24, y: 620, width: size.width - 48, height: 5))
            UIColor(red: 0.98, green: 0.55, blue: 0.68, alpha: 1).setFill()
            c.fill(CGRect(x: 24, y: 620, width: (size.width - 48) * (0.15 + phase * 0.7), height: 5))
            text(caption == nil ? "▶  0:\(String(format: "%02d", Int(12 + phase * 8))) / 0:42" : "❚❚",
                 at: CGPoint(x: 24, y: 640), size: 16, weight: .semibold, color: .white)
            if let caption {
                let box = CGRect(x: 24, y: 690, width: size.width - 48, height: 70)
                UIColor(white: 0, alpha: 0.55).setFill()
                UIBezierPath(roundedRect: box, cornerRadius: 14).fill()
                text(caption, at: CGPoint(x: 40, y: 712), size: 20, weight: .semibold,
                     color: UIColor(red: 1.0, green: 0.92, blue: 0.70, alpha: 1))
            }
        }
    }

    static func callScreen(connected: Bool) -> UIImage {
        let size = screenSize
        return render(size) { c in
            gradient(c, rect: CGRect(origin: .zero, size: size), colors: [
                UIColor(red: 0.20, green: 0.18, blue: 0.26, alpha: 1),
                UIColor(red: 0.42, green: 0.28, blue: 0.36, alpha: 1),
            ], locations: [0, 1])
            let avatar = CGRect(x: size.width / 2 - 70, y: 170, width: 140, height: 140)
            UIColor(red: 0.95, green: 0.72, blue: 0.78, alpha: 1).setFill()
            UIBezierPath(ovalIn: avatar).fill()
            text("M", at: CGPoint(x: avatar.midX - 24, y: avatar.minY + 30), size: 72, weight: .bold, color: .white)
            text("Mom ❤", at: CGPoint(x: size.width / 2 - 62, y: 340), size: 38, weight: .semibold, color: .white)
            text(connected ? "connected · 0:14" : "incoming call…", at: CGPoint(x: size.width / 2 - (connected ? 82 : 76), y: 392),
                 size: 20, weight: .medium, color: UIColor(white: 1, alpha: 0.75))
            if connected {
                UIColor(red: 0.90, green: 0.30, blue: 0.28, alpha: 1).setFill()
                UIBezierPath(ovalIn: CGRect(x: size.width / 2 - 38, y: 680, width: 76, height: 76)).fill()
            } else {
                UIColor(red: 0.30, green: 0.78, blue: 0.42, alpha: 1).setFill()
                UIBezierPath(ovalIn: CGRect(x: size.width - 130, y: 680, width: 76, height: 76)).fill()
                UIColor(red: 0.90, green: 0.30, blue: 0.28, alpha: 1).setFill()
                UIBezierPath(ovalIn: CGRect(x: 54, y: 680, width: 76, height: 76)).fill()
            }
        }
    }

    static func photosScreen(showThen: Bool, showNow: Bool, farmName: String) -> UIImage {
        let size = screenSize
        return render(size) { c in
            UIColor(red: 0.96, green: 0.95, blue: 0.93, alpha: 1).setFill()
            c.fill(CGRect(origin: .zero, size: size))
            text("Mom", at: CGPoint(x: 24, y: 70), size: 26, weight: .bold, color: UIColor(white: 0.15, alpha: 1))
            text(farmName, at: CGPoint(x: 24, y: 104), size: 15, weight: .medium, color: UIColor(white: 0.4, alpha: 1))
            var y: CGFloat = 150
            let photoH: CGFloat = (showThen && showNow) ? 250 : 420
            for (show, weathered, label) in [(showThen, false, "Then"), (showNow, true, "Now")] where show {
                let r = CGRect(x: 24, y: y, width: size.width - 48, height: photoH)
                c.saveGState()
                UIBezierPath(roundedRect: r, cornerRadius: 18).addClip()
                drawFarm(c, rect: r, weathered: weathered, phase: 0.3, kid: !weathered)
                c.restoreGState()
                text(label, at: CGPoint(x: 40, y: y + 14), size: 20, weight: .bold, color: .white)
                y += photoH + 24
            }
        }
    }

    static func movingDayScreen(farmName: String) -> UIImage {
        let size = screenSize
        return render(size) { c in
            UIColor(red: 0.97, green: 0.96, blue: 0.92, alpha: 1).setFill()
            c.fill(CGRect(origin: .zero, size: size))
            text("Moving day", at: CGPoint(x: 28, y: 110), size: 34, weight: .bold, color: UIColor(white: 0.15, alpha: 1))
            text("NYC → \(farmName)", at: CGPoint(x: 28, y: 156), size: 18, weight: .medium, color: UIColor(white: 0.4, alpha: 1))
            for (i, item) in ["Pack clothes", "Nina's photos", "Riding boots", "Keys + coffee", "Hatchback downstairs"].enumerated() {
                let y = 230 + CGFloat(i) * 70
                UIColor(red: 0.42, green: 0.62, blue: 0.36, alpha: 1).setFill()
                UIBezierPath(roundedRect: CGRect(x: 28, y: y, width: 34, height: 34), cornerRadius: 8).fill()
                text("✓", at: CGPoint(x: 36, y: y + 2), size: 22, weight: .bold, color: .white)
                text(item, at: CGPoint(x: 80, y: y + 4), size: 21, weight: .medium, color: UIColor(white: 0.2, alpha: 1))
            }
        }
    }

    /// Landscape print for the framed photo on the wall.
    static func farmPhoto(weathered: Bool) -> UIImage {
        let size = CGSize(width: 512, height: 376)
        return render(size) { c in
            UIColor.white.setFill()
            c.fill(CGRect(origin: .zero, size: size))
            drawFarm(c, rect: CGRect(x: 16, y: 16, width: size.width - 32, height: size.height - 32),
                     weathered: weathered, phase: 0.3, kid: !weathered)
        }
    }

    // MARK: Drawing

    private static func drawFarm(_ c: CGContext, rect r: CGRect, weathered: Bool, phase: CGFloat, kid: Bool) {
        let horizon = r.minY + r.height * 0.52
        gradient(c, rect: CGRect(x: r.minX, y: r.minY, width: r.width, height: horizon - r.minY), colors: weathered
            ? [UIColor(red: 0.62, green: 0.66, blue: 0.70, alpha: 1), UIColor(red: 0.80, green: 0.80, blue: 0.78, alpha: 1)]
            : [UIColor(red: 0.42, green: 0.66, blue: 0.92, alpha: 1), UIColor(red: 0.80, green: 0.90, blue: 0.98, alpha: 1)],
                 locations: [0, 1])
        let grass = weathered ? UIColor(red: 0.52, green: 0.54, blue: 0.34, alpha: 1) : UIColor(red: 0.40, green: 0.64, blue: 0.30, alpha: 1)
        // Rolling hills.
        (weathered ? UIColor(red: 0.50, green: 0.55, blue: 0.42, alpha: 1) : UIColor(red: 0.46, green: 0.68, blue: 0.40, alpha: 1)).setFill()
        UIBezierPath(ovalIn: CGRect(x: r.minX - r.width * 0.2, y: horizon - r.height * 0.12, width: r.width * 0.9, height: r.height * 0.3)).fill()
        UIBezierPath(ovalIn: CGRect(x: r.minX + r.width * 0.4, y: horizon - r.height * 0.09, width: r.width * 0.9, height: r.height * 0.26)).fill()
        grass.setFill()
        c.fill(CGRect(x: r.minX, y: horizon, width: r.width, height: r.maxY - horizon))
        // Barn.
        let barnW = r.width * 0.34, barnH = r.height * 0.26
        let barn = CGRect(x: r.minX + r.width * 0.56, y: horizon - barnH * 0.82, width: barnW, height: barnH)
        let red = weathered ? UIColor(red: 0.55, green: 0.44, blue: 0.38, alpha: 1) : UIColor(red: 0.70, green: 0.20, blue: 0.18, alpha: 1)
        red.setFill()
        c.fill(barn)
        let roof = UIBezierPath()
        roof.move(to: CGPoint(x: barn.minX - 6, y: barn.minY))
        roof.addLine(to: CGPoint(x: barn.midX, y: barn.minY - barnH * 0.45))
        roof.addLine(to: CGPoint(x: barn.maxX + 6, y: barn.minY))
        roof.close()
        (weathered ? UIColor(red: 0.36, green: 0.34, blue: 0.32, alpha: 1) : UIColor(red: 0.30, green: 0.26, blue: 0.24, alpha: 1)).setFill()
        roof.fill()
        UIColor(white: weathered ? 0.7 : 0.95, alpha: 1).setStroke()
        let door = CGRect(x: barn.midX - barnW * 0.16, y: barn.maxY - barnH * 0.55, width: barnW * 0.32, height: barnH * 0.55)
        let doorPath = UIBezierPath(rect: door)
        doorPath.move(to: CGPoint(x: door.minX, y: door.minY))
        doorPath.addLine(to: CGPoint(x: door.maxX, y: door.maxY))
        doorPath.move(to: CGPoint(x: door.maxX, y: door.minY))
        doorPath.addLine(to: CGPoint(x: door.minX, y: door.maxY))
        doorPath.lineWidth = 2
        doorPath.stroke()
        // Paddock fence.
        let fenceY = r.minY + r.height * 0.74
        let rail = UIBezierPath()
        let postCount = 9
        for i in 0..<postCount {
            let px = r.minX + r.width * CGFloat(i) / CGFloat(postCount - 1)
            if weathered && i % 3 == 2 { continue }
            rail.move(to: CGPoint(x: px, y: fenceY - r.height * 0.1))
            rail.addLine(to: CGPoint(x: px, y: fenceY + 4))
        }
        rail.move(to: CGPoint(x: r.minX, y: fenceY - r.height * 0.08))
        rail.addLine(to: CGPoint(x: weathered ? r.midX : r.maxX, y: fenceY - r.height * 0.08))
        rail.move(to: CGPoint(x: r.minX, y: fenceY - r.height * 0.04))
        rail.addLine(to: CGPoint(x: r.maxX, y: fenceY - r.height * 0.04))
        rail.lineWidth = 3
        UIColor(white: weathered ? 0.68 : 0.97, alpha: 1).setStroke()
        rail.stroke()
        if weathered {
            UIColor(red: 0.42, green: 0.46, blue: 0.26, alpha: 1).setStroke()
            let weeds = UIBezierPath()
            for i in 0..<40 {
                let wx = r.minX + CGFloat((i * 37) % 100) / 100 * r.width
                let wy = r.minY + r.height * (0.8 + CGFloat((i * 13) % 20) / 100)
                weeds.move(to: CGPoint(x: wx, y: wy))
                weeds.addLine(to: CGPoint(x: wx + 3, y: wy - r.height * 0.06))
            }
            weeds.lineWidth = 2
            weeds.stroke()
            return
        }
        // Flowers along the rail.
        for i in 0..<14 {
            let fx = r.minX + r.width * CGFloat(i) / 14 + 6
            (i % 2 == 0 ? UIColor(red: 0.98, green: 0.92, blue: 0.40, alpha: 1) : UIColor.white).setFill()
            UIBezierPath(ovalIn: CGRect(x: fx, y: fenceY + 8, width: 6, height: 6)).fill()
        }
        guard kid else { return }
        // Lesson horse with the age-5 rider walking the rail; Nina beside.
        let unit = r.height * 0.1
        let hx = r.minX + r.width * (0.12 + 0.5 * phase)
        let hy = r.minY + r.height * 0.82
        let bob = sin(phase * .pi * 8) * unit * 0.05
        let coat = UIColor(red: 0.50, green: 0.32, blue: 0.20, alpha: 1)
        coat.setStroke()
        let legs = UIBezierPath()
        for (i, lx) in [-0.9, -0.6, 0.6, 0.9].enumerated() {
            let swing = sin(phase * .pi * 8 + CGFloat(i) * 1.6) * unit * 0.25
            legs.move(to: CGPoint(x: hx + CGFloat(lx) * unit, y: hy - unit * 1.0 + bob))
            legs.addLine(to: CGPoint(x: hx + CGFloat(lx) * unit + swing, y: hy))
        }
        legs.lineWidth = unit * 0.22
        legs.lineCapStyle = .round
        legs.stroke()
        coat.setFill()
        UIBezierPath(ovalIn: CGRect(x: hx - unit * 1.2, y: hy - unit * 1.7 + bob, width: unit * 2.4, height: unit * 0.95)).fill()
        let neck = UIBezierPath()
        neck.move(to: CGPoint(x: hx + unit * 0.8, y: hy - unit * 1.5 + bob))
        neck.addLine(to: CGPoint(x: hx + unit * 1.35, y: hy - unit * 2.4 + bob))
        neck.lineWidth = unit * 0.5
        neck.lineCapStyle = .round
        neck.stroke()
        UIBezierPath(ovalIn: CGRect(x: hx + unit * 1.2, y: hy - unit * 2.65 + bob, width: unit * 0.8, height: unit * 0.42)).fill()
        UIColor(red: 0.14, green: 0.10, blue: 0.08, alpha: 1).setFill()
        UIBezierPath(rect: CGRect(x: hx + unit * 0.95, y: hy - unit * 2.5 + bob, width: unit * 0.15, height: unit * 0.9)).fill()
        // Child rider: red plaid body, pink helmet.
        UIColor(red: 0.70, green: 0.24, blue: 0.22, alpha: 1).setFill()
        UIBezierPath(roundedRect: CGRect(x: hx - unit * 0.25, y: hy - unit * 2.5 + bob, width: unit * 0.45, height: unit * 0.8), cornerRadius: unit * 0.15).fill()
        UIColor(red: 0.96, green: 0.84, blue: 0.74, alpha: 1).setFill()
        UIBezierPath(ovalIn: CGRect(x: hx - unit * 0.22, y: hy - unit * 2.95 + bob, width: unit * 0.4, height: unit * 0.42)).fill()
        UIColor(red: 0.96, green: 0.68, blue: 0.78, alpha: 1).setFill()
        UIBezierPath(ovalIn: CGRect(x: hx - unit * 0.26, y: hy - unit * 3.08 + bob, width: unit * 0.48, height: unit * 0.3)).fill()
        // Nina.
        let nx = hx - unit * 2.2
        UIColor(red: 0.36, green: 0.44, blue: 0.58, alpha: 1).setFill()
        UIBezierPath(roundedRect: CGRect(x: nx - unit * 0.3, y: hy - unit * 2.2, width: unit * 0.6, height: unit * 1.5), cornerRadius: unit * 0.2).fill()
        UIColor(red: 0.30, green: 0.26, blue: 0.24, alpha: 1).setFill()
        c.fill(CGRect(x: nx - unit * 0.22, y: hy - unit * 0.7, width: unit * 0.16, height: unit * 0.7))
        c.fill(CGRect(x: nx + unit * 0.06, y: hy - unit * 0.7, width: unit * 0.16, height: unit * 0.7))
        UIColor(red: 0.94, green: 0.82, blue: 0.72, alpha: 1).setFill()
        UIBezierPath(ovalIn: CGRect(x: nx - unit * 0.22, y: hy - unit * 2.65, width: unit * 0.44, height: unit * 0.46)).fill()
        UIColor(white: 0.88, alpha: 1).setFill()
        UIBezierPath(ovalIn: CGRect(x: nx - unit * 0.25, y: hy - unit * 2.75, width: unit * 0.5, height: unit * 0.22)).fill()
    }

    private static func render(_ size: CGSize, _ draw: (CGContext) -> Void) -> UIImage {
        let clamped = MetalTextureLimit.clampSize(size)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = true
        return UIGraphicsImageRenderer(size: clamped, format: format).image { ctx in
            draw(ctx.cgContext)
        }
    }

    private static func gradient(_ c: CGContext, rect: CGRect, colors: [UIColor], locations: [CGFloat]) {
        guard let grad = CGGradient(
            colorsSpace: CGColorSpaceCreateDeviceRGB(),
            colors: colors.map(\.cgColor) as CFArray,
            locations: locations
        ) else { return }
        c.saveGState()
        c.clip(to: rect)
        c.drawLinearGradient(grad, start: CGPoint(x: rect.midX, y: rect.minY), end: CGPoint(x: rect.midX, y: rect.maxY), options: [])
        c.restoreGState()
    }

    private static func text(_ s: String, at p: CGPoint, size: CGFloat, weight: UIFont.Weight, color: UIColor) {
        let font = UIFont.systemFont(ofSize: size, weight: weight)
        NSAttributedString(string: s, attributes: [.font: font, .foregroundColor: color]).draw(at: p)
    }
}
