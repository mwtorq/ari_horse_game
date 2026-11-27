import SceneKit
import UIKit

/// Dense lofted Morgan — muscle volumes baked into subdivided skin (not capsules / glossy spheres).
final class Horse3DNode: SCNNode {
    private(set) var gait: Gait = .halt
    var headingYaw: Float = 0
    private var phase: Float = 0
    private var coat: MorganCoat
    private let bodyRoot = SCNNode()
    private let neckNode = SCNNode()
    private let maneRoot = SCNNode()
    private let tailRoot = SCNNode()
    private var legNodes: [SCNNode] = []
    private var bodyMat: SCNMaterial!
    private var maneMat: SCNMaterial!

    /// Organic control stations (x, cy, rx, ry, sag) — chest flare, barrel, loin tuck, haunch mass.
    private static let bodyCtrl: [GeometryKit3D.Station] = [
        .init(x: 0.96, cy: 1.10, rx: 0.02, ry: 0.04),
        .init(x: 0.90, cy: 1.12, rx: 0.055, ry: 0.10),
        .init(x: 0.82, cy: 1.145, rx: 0.11, ry: 0.20),
        .init(x: 0.72, cy: 1.165, rx: 0.155, ry: 0.275),
        .init(x: 0.58, cy: 1.185, rx: 0.195, ry: 0.33),
        .init(x: 0.42, cy: 1.195, rx: 0.215, ry: 0.35, sag: 0.045),
        .init(x: 0.26, cy: 1.195, rx: 0.218, ry: 0.345, sag: 0.06),
        .init(x: 0.10, cy: 1.188, rx: 0.212, ry: 0.325, sag: 0.052),
        .init(x: -0.06, cy: 1.182, rx: 0.205, ry: 0.305, sag: 0.035),
        .init(x: -0.22, cy: 1.190, rx: 0.200, ry: 0.295, sag: 0.02),
        .init(x: -0.38, cy: 1.205, rx: 0.205, ry: 0.310),
        .init(x: -0.52, cy: 1.215, rx: 0.215, ry: 0.330),
        .init(x: -0.64, cy: 1.200, rx: 0.190, ry: 0.290),
        .init(x: -0.74, cy: 1.165, rx: 0.145, ry: 0.220),
        .init(x: -0.82, cy: 1.135, rx: 0.090, ry: 0.140),
        .init(x: -0.88, cy: 1.115, rx: 0.040, ry: 0.070),
        .init(x: -0.92, cy: 1.105, rx: 0.015, ry: 0.030),
    ]

    init(coat: MorganCoat) {
        self.coat = coat
        super.init()
        name = "horse3d"
        build()
        apply(coat: coat)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func setGait(_ next: Gait) { gait = next }

    func apply(coat: MorganCoat) {
        self.coat = coat
        let colors = RanchPalette.coat(coat)
        bodyMat = Materials3D.coatSatin(colors.body)
        maneMat = Materials3D.matte(colors.mane, roughness: 0.72)
        bodyRoot.enumerateChildNodes { n, _ in
            if n.name == "coatPart" { n.geometry?.firstMaterial = bodyMat }
        }
        maneRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
        tailRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
        bodyRoot.enumerateChildNodes { n, _ in
            if n.name == "sock" { n.isHidden = !colors.socks }
        }
    }

    func update(deltaTime: Float) {
        eulerAngles.y = headingYaw
        let hz = Float(gait.strideHz)
        if hz > 0.01 {
            phase += deltaTime * hz * (.pi * 2)
            let amp: Float = gait == .gallop ? 0.40 : gait == .piaffe ? 0.34 : gait == .canter ? 0.30 : 0.20
            for (i, leg) in legNodes.enumerated() {
                let offset: Float
                switch gait {
                case .halt: offset = 0
                case .walk, .trot, .passage: offset = (i == 0 || i == 3) ? 0 : .pi
                case .piaffe: offset = Float(i) * (.pi / 2)
                case .pirouette: offset = Float(i) * 0.4
                case .canter, .gallop: offset = Float(i) * 0.55
                }
                leg.eulerAngles.x = sin(phase + offset) * amp
            }
            bodyRoot.position.y = sin(phase * 0.5) * (gait == .gallop ? 0.035 : 0.018)
            neckNode.eulerAngles.x = (gait == .pirouette ? -0.16 : -0.07) + sin(phase * 0.35) * 0.025
            maneRoot.eulerAngles.z = sin(phase * 0.6) * 0.04
            tailRoot.eulerAngles.z = 0.55 + sin(phase * 0.75) * 0.1
        } else {
            for leg in legNodes { leg.eulerAngles.x = 0 }
            bodyRoot.position.y = 0
            neckNode.eulerAngles.x = -0.1
            tailRoot.eulerAngles.z = 0.55
        }
    }

    private func build() {
        let colors = RanchPalette.coat(coat)
        bodyMat = Materials3D.coatSatin(colors.body)
        maneMat = Materials3D.matte(colors.mane, roughness: 0.72)
        let hoofMat = Materials3D.matte(UIColor(white: 0.12, alpha: 1), roughness: 0.92)

        // Dense lofted barrel — primary organic volume
        let dense = GeometryKit3D.densify(Self.bodyCtrl, count: 80)
        let loftGeo = GeometryKit3D.loft(dense, radial: 48, material: bodyMat, capEnds: true)
        let loftNode = SCNNode(geometry: loftGeo)
        loftNode.name = "coatPart"
        loftNode.castsShadow = true
        bodyRoot.addChildNode(loftNode)

        // Neck loft (arched)
        neckNode.position = SCNVector3(0.52, 1.26, 0)
        let neckStations: [GeometryKit3D.Station] = [
            .init(x: 0, cy: 0, rx: 0.12, ry: 0.13),
            .init(x: 0.14, cy: 0.10, rx: 0.11, ry: 0.12),
            .init(x: 0.28, cy: 0.22, rx: 0.10, ry: 0.11),
            .init(x: 0.40, cy: 0.34, rx: 0.095, ry: 0.105),
            .init(x: 0.50, cy: 0.44, rx: 0.090, ry: 0.100),
            .init(x: 0.58, cy: 0.50, rx: 0.085, ry: 0.095),
        ]
        let neckMesh = SCNNode(geometry: GeometryKit3D.loft(GeometryKit3D.densify(neckStations, count: 32), radial: 36, material: bodyMat))
        neckMesh.name = "coatPart"
        neckMesh.eulerAngles.z = -0.98
        neckMesh.castsShadow = true
        neckNode.addChildNode(neckMesh)

        // Head loft
        let headStations: [GeometryKit3D.Station] = [
            .init(x: 0, cy: 0.02, rx: 0.072, ry: 0.095, sag: 0.02),
            .init(x: 0.08, cy: 0.01, rx: 0.088, ry: 0.110, sag: 0.042),
            .init(x: 0.18, cy: 0.0, rx: 0.092, ry: 0.115, sag: 0.05),
            .init(x: 0.30, cy: -0.02, rx: 0.080, ry: 0.098, sag: 0.03),
            .init(x: 0.42, cy: -0.04, rx: 0.068, ry: 0.080, sag: 0.015),
            .init(x: 0.52, cy: -0.05, rx: 0.056, ry: 0.066, sag: 0.008),
            .init(x: 0.60, cy: -0.04, rx: 0.042, ry: 0.050),
            .init(x: 0.66, cy: -0.02, rx: 0.022, ry: 0.028),
        ]
        let head = SCNNode(geometry: GeometryKit3D.loft(GeometryKit3D.densify(headStations, count: 36), radial: 36, material: bodyMat))
        head.name = "coatPart"
        head.position = SCNVector3(0.40, 0.34, 0)
        head.eulerAngles.z = -0.28
        head.castsShadow = true
        neckNode.addChildNode(head)

        let blaze = SCNNode(geometry: SCNBox(width: 0.035, height: 0.16, length: 0.018, chamferRadius: 0.006))
        blaze.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.94, alpha: 1))
        blaze.position = SCNVector3(0.72, 0.30, 0)
        neckNode.addChildNode(blaze)

        for z in [-0.07, 0.07] as [Float] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.018))
            eye.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.12, green: 0.08, blue: 0.05, alpha: 1), roughness: 0.4)
            eye.position = SCNVector3(0.58, 0.40, z)
            neckNode.addChildNode(eye)
            let highlight = SCNNode(geometry: SCNSphere(radius: 0.005))
            highlight.geometry?.firstMaterial = Materials3D.matte(UIColor.white, roughness: 0.35)
            highlight.position = SCNVector3(0.595, 0.405, z * 0.85)
            neckNode.addChildNode(highlight)
            let ear = GeometryKit3D.softCapsule(radius: 0.022, height: 0.10, material: bodyMat)
            ear.name = "coatPart"
            ear.position = SCNVector3(0.48, 0.52, z)
            ear.eulerAngles.z = -0.35
            ear.eulerAngles.x = z > 0 ? 0.15 : -0.15
            neckNode.addChildNode(ear)
        }

        // Mane as many thin ribbon strands with slight variation (not one blocky mass)
        for layer in 0..<3 {
            let layerOff = Float(layer) * 0.018
            for i in 0..<36 {
                let t = Float(i) / 35
                let wiggle = sin(t * 9 + Float(layer) * 1.7) * 0.012
                let card = GeometryKit3D.ribbonCard(
                    width: CGFloat(0.018 + (1 - t) * 0.012 + Float(layer) * 0.004),
                    height: CGFloat(0.22 + t * 0.18 + Float(layer) * 0.04),
                    material: maneMat
                )
                card.position = SCNVector3(
                    0.06 + t * 0.34 + layerOff * 0.3,
                    0.18 - t * 0.04 - Float(layer) * 0.02,
                    (t - 0.5) * 0.14 + wiggle + Float(layer - 1) * 0.02
                )
                card.eulerAngles.z = -0.45 - t * 0.55 - Float(layer) * 0.08
                card.eulerAngles.y = (t - 0.5) * 0.55 + Float(layer - 1) * 0.12
                card.eulerAngles.x = wiggle * 4
                maneRoot.addChildNode(card)
            }
        }
        for i in 0..<12 {
            let card = GeometryKit3D.ribbonCard(width: 0.016, height: 0.16 + CGFloat(i % 4) * 0.02, material: maneMat)
            card.position = SCNVector3(0.42 + Float(i) * 0.012, 0.42, (Float(i) - 5.5) * 0.01)
            card.eulerAngles.z = -1.05 - Float(i % 3) * 0.05
            maneRoot.addChildNode(card)
        }
        neckNode.addChildNode(maneRoot)
        bodyRoot.addChildNode(neckNode)

        // Tail — many thin ribbon locks
        tailRoot.position = SCNVector3(-0.82, 1.16, 0)
        for i in 0..<32 {
            let card = GeometryKit3D.ribbonCard(
                width: CGFloat(0.02 + Float(i % 4) * 0.006),
                height: CGFloat(0.48 + Float(i % 5) * 0.05),
                material: maneMat
            )
            card.position = SCNVector3(-0.04 - Float(i % 3) * 0.012, -0.08, (Float(i) - 15.5) * 0.012)
            card.eulerAngles.z = 0.85 + Float(i) * 0.008 + Float(i % 5) * 0.02
            card.eulerAngles.y = (Float(i) - 15.5) * 0.018
            card.eulerAngles.x = Float((i % 7) - 3) * 0.03
            tailRoot.addChildNode(card)
        }
        bodyRoot.addChildNode(tailRoot)

        // Slender articulated legs (secondary capsules OK at cannon scale)
        let legOffsets: [(Float, Float, Bool)] = [
            (0.34, 0.105, true), (0.34, -0.105, true),
            (-0.38, 0.11, false), (-0.38, -0.11, false)
        ]
        for (x, z, front) in legOffsets {
            let root = SCNNode()
            root.position = SCNVector3(x, 0.98, z)
            let upperH: CGFloat = front ? 0.38 : 0.40
            let upper = GeometryKit3D.softCapsule(radius: 0.042, height: upperH, material: bodyMat)
            upper.name = "coatPart"
            upper.position = SCNVector3(0, -0.20, 0)
            root.addChildNode(upper)
            let lower = GeometryKit3D.softCapsule(radius: 0.030, height: 0.34, material: bodyMat)
            lower.name = "coatPart"
            lower.position = SCNVector3(0, -0.40, 0)
            upper.addChildNode(lower)
            let sock = GeometryKit3D.softCapsule(radius: 0.034, height: 0.14, material: Materials3D.matte(UIColor(white: 0.94, alpha: 1)))
            sock.name = "sock"
            sock.position = SCNVector3(0, -0.14, 0)
            sock.isHidden = !colors.socks
            lower.addChildNode(sock)
            let hoof = SCNNode(geometry: SCNSphere(radius: 0.036))
            hoof.geometry?.firstMaterial = hoofMat
            hoof.scale = SCNVector3(1.15, 0.48, 1.35)
            hoof.position = SCNVector3(0, -0.20, 0.01)
            lower.addChildNode(hoof)
            bodyRoot.addChildNode(root)
            legNodes.append(root)
        }

        let pad = SCNNode(geometry: SCNBox(width: 0.34, height: 0.04, length: 0.38, chamferRadius: 0.02))
        pad.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.42, blue: 0.48, alpha: 1), roughness: 0.7)
        pad.position = SCNVector3(0.04, 1.36, 0)
        bodyRoot.addChildNode(pad)
        let seat = SCNNode(geometry: SCNBox(width: 0.28, height: 0.08, length: 0.32, chamferRadius: 0.03))
        seat.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.38, green: 0.22, blue: 0.14, alpha: 1), roughness: 0.55)
        seat.position = SCNVector3(0.04, 1.42, 0)
        bodyRoot.addChildNode(seat)

        for z in [-0.08, 0.08] as [Float] {
            let cheek = SCNNode(geometry: SCNBox(width: 0.02, height: 0.18, length: 0.01, chamferRadius: 0.004))
            cheek.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.32, green: 0.18, blue: 0.10, alpha: 1), roughness: 0.55)
            cheek.position = SCNVector3(0.55, 0.34, z)
            neckNode.addChildNode(cheek)
        }

        addChildNode(bodyRoot)
        castsShadow = true
    }
}
