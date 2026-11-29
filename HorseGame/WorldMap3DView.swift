import Combine
import SceneKit
import SwiftUI
import UIKit
import simd

/// Immersive 3D world map (replaces the 2D SpriteKit map). Pan / pinch / twist the camera,
/// tap a hub pin, then travel there — same fast-travel rules as `TravelSheet`.
struct WorldMap3DView: View {
    @ObservedObject var session: GameSession
    var playerAt: WorldPlace = .pasture
    var onTravel: (WorldPlace) -> Void
    var onClose: () -> Void
    @StateObject private var holder = WorldMapHolder()

    var body: some View {
        let controller = holder.ensure(session: session, playerAt: playerAt)
        ZStack {
            WorldMapSCNRepresentable(controller: controller)
                .ignoresSafeArea()
            WorldMapOverlay(controller: controller, session: session, onTravel: onTravel, onClose: onClose)
        }
    }
}

final class WorldMapHolder: ObservableObject {
    private(set) var controller: WorldMap3DController?

    func ensure(session: GameSession, playerAt: WorldPlace) -> WorldMap3DController {
        if let controller { return controller }
        let created = WorldMap3DController(session: session, playerAt: playerAt)
        controller = created
        return created
    }
}

private struct WorldMapOverlay: View {
    @ObservedObject var controller: WorldMap3DController
    @ObservedObject var session: GameSession
    var onTravel: (WorldPlace) -> Void
    var onClose: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                Text("World map")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(RanchPalette.hudInk))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(RanchPalette.cream).opacity(0.92), in: RoundedRectangle(cornerRadius: 12))
                Spacer()
                Button("Overview") { controller.resetCamera(animated: true) }
                Button("Ranch") { onClose() }
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(red: 0.18, green: 0.48, blue: 0.38))
            .padding(.horizontal, 12)
            .padding(.top, 8)

            Spacer()

            if let place = controller.selected {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(place.label)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                        Spacer()
                        Text(controller.status(for: place))
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(controller.canTravel(to: place) ? Color.green : Color.secondary)
                    }
                    if !session.toast.isEmpty {
                        Text(session.toast)
                            .font(.system(size: 12, design: .rounded))
                            .foregroundStyle(.secondary)
                    }
                    HStack(spacing: 10) {
                        Button("Travel") {
                            if let destination = controller.confirmTravel() { onTravel(destination) }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(!controller.canTravel(to: place))
                        Button("Focus") { controller.focus(on: place) }
                            .buttonStyle(.bordered)
                        Button("Clear") { controller.select(nil) }
                            .buttonStyle(.bordered)
                    }
                    .tint(Color(RanchPalette.accent))
                }
                .foregroundStyle(Color(RanchPalette.hudInk))
                .padding(12)
                .background(Color(RanchPalette.cream).opacity(0.94), in: RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal, 12)
            } else {
                Text(controller.isReady ? "Drag to pan · pinch to zoom · twist to turn · tap a pin" : "Building the world…")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(RanchPalette.hudInk))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color(RanchPalette.cream).opacity(0.92), in: RoundedRectangle(cornerRadius: 12))
            }

            HStack {
                Text(controller.densifySummary)
                    .font(.system(size: 10, weight: .medium, design: .rounded))
                    .foregroundStyle(Color(RanchPalette.hudInk).opacity(0.75))
                Spacer()
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 10)
        }
        .overlay {
            if !controller.isReady {
                ProgressView()
                    .controlSize(.large)
                    .tint(Color(RanchPalette.accent))
            }
        }
    }
}

private struct WorldMapSCNRepresentable: UIViewRepresentable {
    let controller: WorldMap3DController

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        controller.attach(to: view)
        return view
    }

    func updateUIView(_ uiView: SCNView, context: Context) {
        uiView.pointOfView = controller.cameraNode
    }
}

final class WorldMap3DController: NSObject, ObservableObject {
    let scene = SCNScene()
    let cameraNode = SCNNode()
    @Published private(set) var isReady = false
    @Published private(set) var selected: WorldPlace?
    @Published private(set) var densifySummary = ""

    private let session: GameSession
    private var hubMarkers: [WorldPlace: SCNNode] = [:]
    private var scaledMarkers: [SCNNode] = []
    private weak var view: SCNView?
    private var target = SIMD2<Float>(0, 0)
    private var distance: Float = 0
    private var yaw: Float = 0
    private let pitch: Float = 0.95

    private static let overviewTarget = SIMD2<Float>(0, -150)
    private static let overviewDistance: Float = 8200
    private static let minDistance: Float = 220
    private static let maxDistance: Float = 9500

    init(session: GameSession, playerAt: WorldPlace) {
        self.session = session
        super.init()
        let camera = SCNCamera()
        camera.zNear = 2
        camera.zFar = 40000
        camera.fieldOfView = 50
        cameraNode.camera = camera
        cameraNode.name = "worldmapCamera"
        scene.rootNode.addChildNode(cameraNode)
        WorldMapSCNWorld.applyLighting(scene)
        resetCamera(animated: false)

        let save = session.save
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let built = WorldMapSCNWorld.build(save: save, playerAt: playerAt)
            DispatchQueue.main.async {
                guard let self else { return }
                self.scene.rootNode.addChildNode(built.root)
                self.hubMarkers = built.hubMarkers
                self.scaledMarkers = Array(built.hubMarkers.values) + built.wildMarkers + [built.playerMarker]
                self.densifySummary = built.densify.summary
                self.isReady = true
                SimReadyMarker.mark("worldmap")
                self.updateCamera()
            }
        }
    }

    func attach(to view: SCNView) {
        self.view = view
        view.scene = scene
        view.pointOfView = cameraNode
        view.backgroundColor = RanchPalette.skyMid
        view.antialiasingMode = .multisampling4X
        view.preferredFramesPerSecond = 60
        view.allowsCameraControl = false
        view.autoenablesDefaultLighting = false
        view.isPlaying = true

        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        pan.maximumNumberOfTouches = 1
        let pinch = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
        let twist = UIRotationGestureRecognizer(target: self, action: #selector(handleTwist(_:)))
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        let doubleTap = UITapGestureRecognizer(target: self, action: #selector(handleDoubleTap(_:)))
        doubleTap.numberOfTapsRequired = 2
        tap.require(toFail: doubleTap)
        pinch.delegate = self
        twist.delegate = self
        [pan, pinch, twist, tap, doubleTap].forEach { view.addGestureRecognizer($0) }
    }

    // MARK: - Travel (mirrors TravelSheet rules)

    func canTravel(to place: WorldPlace) -> Bool { session.save.canFastTravel(to: place) }

    func status(for place: WorldPlace) -> String {
        let known = canTravel(to: place)
        let viaTrailer = known && !session.save.explored.contains(place.rawValue) && session.save.hasTrailer
        return known ? (viaTrailer ? "Trailer" : "Go") : "Locked"
    }

    func confirmTravel() -> WorldPlace? {
        guard let place = selected else { return nil }
        guard canTravel(to: place) else {
            session.flash(session.save.hasTrailer ? "Not on trailer routes" : "Not discovered yet")
            return nil
        }
        if !session.save.explored.contains(place.rawValue) && session.save.hasTrailer {
            session.mutate { $0.discover(place) }
        }
        return place
    }

    func select(_ place: WorldPlace?) {
        for marker in hubMarkers.values {
            marker.childNode(withName: "selectionRing", recursively: false)?.removeFromParentNode()
        }
        selected = place
        session.flash("")
        if let place, let marker = hubMarkers[place] {
            marker.addChildNode(WorldMapSCNWorld.selectionRing())
            LocaleAudio.playInteract(.tap)
        }
    }

    func focus(on place: WorldPlace) {
        moveCamera(to: WorldMapLayout3D.position(of: place), distance: 420, animated: true)
    }

    func resetCamera(animated: Bool) {
        yaw = 0
        moveCamera(to: Self.overviewTarget, distance: Self.overviewDistance, animated: animated)
    }

    // MARK: - Camera

    private func moveCamera(to point: SIMD2<Float>, distance d: Float, animated: Bool) {
        target = point
        distance = d
        if animated {
            SCNTransaction.begin()
            SCNTransaction.animationDuration = 0.7
            updateCamera()
            SCNTransaction.commit()
        } else {
            updateCamera()
        }
    }

    private func updateCamera() {
        let half = WorldMapLayout3D.worldHalf
        target.x = min(max(target.x, -half), half)
        target.y = min(max(target.y, -half), half)
        distance = min(max(distance, Self.minDistance), Self.maxDistance)
        let groundY = max(0, WorldMapTerrain.height(target.x, target.y))
        let horizontal = distance * cos(pitch)
        cameraNode.position = SCNVector3(
            target.x + sin(yaw) * horizontal,
            groundY + distance * sin(pitch),
            target.y + cos(yaw) * horizontal
        )
        cameraNode.look(at: SCNVector3(target.x, groundY, target.y))
        if let bounds = view?.bounds, bounds.width > 0 {
            // Portrait keeps the field of view on the narrow axis so the whole mainland still fits.
            cameraNode.camera?.projectionDirection = bounds.width < bounds.height ? .horizontal : .vertical
        }
        let k = distance * 0.014
        for marker in scaledMarkers {
            marker.scale = SCNVector3(k, k, k)
        }
        scene.fogStartDistance = CGFloat(distance * 1.2)
        scene.fogEndDistance = CGFloat(distance * 2.8)
    }

    @objc private func handlePan(_ g: UIPanGestureRecognizer) {
        guard let view else { return }
        let t = g.translation(in: view)
        g.setTranslation(.zero, in: view)
        let metersPerPoint = distance / Float(max(view.bounds.height, 1)) * 1.1
        let right = SIMD2<Float>(cos(yaw), -sin(yaw))
        let forward = SIMD2<Float>(-sin(yaw), -cos(yaw))
        target -= right * Float(t.x) * metersPerPoint
        target += forward * Float(t.y) * metersPerPoint
        updateCamera()
    }

    @objc private func handlePinch(_ g: UIPinchGestureRecognizer) {
        guard g.scale > 0 else { return }
        distance /= Float(g.scale)
        g.scale = 1
        updateCamera()
    }

    @objc private func handleTwist(_ g: UIRotationGestureRecognizer) {
        yaw -= Float(g.rotation)
        g.rotation = 0
        updateCamera()
    }

    @objc private func handleTap(_ g: UITapGestureRecognizer) {
        guard let view, isReady else { return }
        select(nearestMarker(to: g.location(in: view), in: view))
    }

    @objc private func handleDoubleTap(_ g: UITapGestureRecognizer) {
        guard let view, isReady else { return }
        if let place = nearestMarker(to: g.location(in: view), in: view) {
            select(place)
            focus(on: place)
        } else if distance < Self.overviewDistance * 0.6 {
            resetCamera(animated: true)
        } else {
            moveCamera(to: target, distance: distance * 0.4, animated: true)
        }
    }

    /// Hub pin whose head projects closest to the touch (≤ 44 pt).
    private func nearestMarker(to point: CGPoint, in view: SCNView) -> WorldPlace? {
        var best: (place: WorldPlace, d: CGFloat)?
        for (place, marker) in hubMarkers {
            let base = marker.worldPosition
            let head = SCNVector3(base.x, base.y + 1.12 * marker.scale.y, base.z)
            let projected = view.projectPoint(head)
            guard projected.z > 0, projected.z < 1 else { continue }
            let d = hypot(CGFloat(projected.x) - point.x, CGFloat(projected.y) - point.y)
            if d <= 44, d < (best?.d ?? .greatestFiniteMagnitude) {
                best = (place, d)
            }
        }
        return best?.place
    }
}

extension WorldMap3DController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer,
                           shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        true
    }
}
