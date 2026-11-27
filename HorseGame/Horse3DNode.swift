import SceneKit
import UIKit

/// Lush SceneKit Morgan — dense loft skin, Ride and Rescue grace (not chunky).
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

    /// Organic control stations (x, cy, rx, ry) — continuous curves, chest flare, haunch mass.
    private static let bodyCtrl: [GeometryKit3D.Station] = [
        .init(x: 0.96, cy: 1.10, rx: 0.02, ry: 0.04),
        .init(x: 0.90, cy: 1.12, rx: 0.05, ry: 0.09),
        .init(x: 0.82, cy: 1.14, rx: 0.10, ry: 0.18),
        .init(x: 0.72, cy: 1.16, rx: 0.15, ry: 0.26),
        .init(x: 0.58, cy: 1.18, rx: 0.19, ry: 0.32),
        .init(x: 0.42, cy: 1.19, rx: 0.21, ry: 0.34, sag: 0.04),
        .init(x: 0.26, cy: 1.19, rx: 0.21, ry: 0.33, sag: 0.055),
        .init(x: 0.10, cy: 1.185, rx: 0.21, ry: 0.32, sag: 0.05),
        .init(x: -0.06, cy: 1.18, rx: 0.205, ry: 0.30, sag: 0.035),
        .init(x: -0.22, cy: 1.185, rx: 0.20, ry: 0.29, sag: 0.02),
        .init(x: -0.38, cy: 1.195, rx: 0.198, ry: 0.295),
        .init(x: -0.52, cy: 1.205, rx: 0.20, ry: 0.305),
        .init(x: -0.64, cy: 1.195, rx: 0.185, ry: 0.28),
        .init(x: -0.74, cy: 1.165, rx: 0.145, ry: 0.22),
        .init(x: -0.82, cy: 1.135, rx: 0.09, ry: 0.14),
        .init(x: -0.88, cy: 1.115, rx: 0.04, ry: 0.07),
        .init(x: -0.92, cy: 1.105, rx: 0.015, ry: 0.03),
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
        maneMat = Materials3D.satin(colors.mane, roughness: 0.58)
        bodyRoot.enumerateChildNodes { n, _ in
            if n.name == "coatPart" { n.geometry?.firstMaterial = bodyMat }
        }
        maneRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
        tailRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
        // Rebuild socks visibility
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
        maneMat = Materials3D.satin(colors.mane, roughness: 0.58)
        let hoofMat = Materials3D.matte(UIColor(white: 0.12, alpha: 1), roughness: 0.92)

        // Dense lofted barrel
        let dense = GeometryKit3D.densify(Self.bodyCtrl, count: 56)
        let loftGeo = GeometryKit3D.loft(dense, radial: 40, material: bodyMat)
        let loftNode = SCNNode(geometry: loftGeo)
        loftNode.name = "coatPart"
        loftNode.castsShadow = true
        bodyRoot.addChildNode(loftNode)

        // Muscle soft masses
        for (pos, sx, sy, sz) in [
            (SCNVector3(0.40, 1.15, 0), Float(0.88), Float(0.95), Float(1.18)),
            (SCNVector3(-0.48, 1.16, 0), Float(0.95), Float(1.05), Float(1.12)),
        ] as [(SCNVector3, Float, Float, Float)] {
            let mass = SCNNode(geometry: SCNSphere(radius: 0.22))
            mass.name = "coatPart"
            mass.geometry?.firstMaterial = bodyMat
            mass.scale = SCNVector3(sx, sy, sz)
            mass.position = pos
            mass.castsShadow = true
            bodyRoot.addChildNode(mass)
        }

        // Neck — arched graceful
        neckNode.position = SCNVector3(0.52, 1.26, 0)
        let neckStations: [GeometryKit3D.Station] = [
            .init(x: 0, cy: 0, rx: 0.11, ry: 0.12),
            .init(x: 0.18, cy: 0.14, rx: 0.10, ry: 0.11),
            .init(x: 0.34, cy: 0.28, rx: 0.09, ry: 0.10),
            .init(x: 0.48, cy: 0.38, rx: 0.085, ry: 0.095),
        ]
        // Orient neck loft along local +X then tilt
        let neckLoft = GeometryKit3D.loft(neckStations, radial: 28, material: bodyMat)
        let neckMesh = SCNNode(geometry: neckLoft)
        neckMesh.name = "coatPart"
        neckMesh.eulerAngles.z = -0.95
        neckMesh.castsShadow = true
        neckNode.addChildNode(neckMesh)

        // Head — connected, almond eyes
        let head = SCNNode(geometry: SCNSphere(radius: 0.125))
        head.name = "coatPart"
        head.geometry?.firstMaterial = bodyMat
        head.scale = SCNVector3(1.45, 0.88, 0.70)
        head.position = SCNVector3(0.42, 0.34, 0)
        head.castsShadow = true
        neckNode.addChildNode(head)

        let muzzle = GeometryKit3D.softCapsule(radius: 0.048, height: 0.20, material: bodyMat)
        muzzle.name = "coatPart"
        muzzle.eulerAngles.z = .pi / 2
        muzzle.position = SCNVector3(0.62, 0.30, 0)
        neckNode.addChildNode(muzzle)

        let blaze = SCNNode(geometry: SCNBox(width: 0.04, height: 0.16, length: 0.02, chamferRadius: 0.01))
        blaze.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.94, alpha: 1))
        blaze.position = SCNVector3(0.52, 0.36, 0.0)
        neckNode.addChildNode(blaze)

        for z in [-0.06, 0.06] as [Float] {
            let socket = SCNNode(geometry: SCNSphere(radius: 0.028))
            socket.name = "coatPart"
            socket.geometry?.firstMaterial = bodyMat
            socket.scale = SCNVector3(0.7, 0.55, 1)
            socket.position = SCNVector3(0.46, 0.38, z)
            neckNode.addChildNode(socket)
            let eye = SCNNode(geometry: SCNSphere(radius: 0.016))
            eye.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.12, green: 0.08, blue: 0.05, alpha: 1))
            eye.position = SCNVector3(0.48, 0.38, z)
            neckNode.addChildNode(eye)
            let highlight = SCNNode(geometry: SCNSphere(radius: 0.005))
            highlight.geometry?.firstMaterial = Materials3D.satin(UIColor.white, roughness: 0.2)
            highlight.position = SCNVector3(0.49, 0.385, z * 0.85)
            neckNode.addChildNode(highlight)
        }

        // Ears
        for z in [-0.05, 0.05] as [Float] {
            let ear = GeometryKit3D.softCapsule(radius: 0.022, height: 0.10, material: bodyMat)
            ear.name = "coatPart"
            ear.position = SCNVector3(0.38, 0.48, z)
            ear.eulerAngles.z = -0.35
            ear.eulerAngles.x = z > 0 ? 0.15 : -0.15
            neckNode.addChildNode(ear)
        }

        // Dense mane locks (volume, soft fall)
        for i in 0..<18 {
            let t = Float(i) / 17
            let lock = GeometryKit3D.softCapsule(radius: CGFloat(0.022 + (1 - t) * 0.012), height: CGFloat(0.28 + t * 0.12), material: maneMat)
            lock.position = SCNVector3(0.06 + t * 0.28, 0.18 - t * 0.04, (t - 0.5) * 0.1)
            lock.eulerAngles.z = -0.45 - t * 0.5
            lock.eulerAngles.y = (t - 0.5) * 0.35
            maneRoot.addChildNode(lock)
        }
        // Forelock
        for i in 0..<5 {
            let lock = GeometryKit3D.softCapsule(radius: 0.018, height: 0.16, material: maneMat)
            lock.position = SCNVector3(0.40 + Float(i) * 0.02, 0.42, (Float(i) - 2) * 0.015)
            lock.eulerAngles.z = -1.1
            maneRoot.addChildNode(lock)
        }
        neckNode.addChildNode(maneRoot)
        bodyRoot.addChildNode(neckNode)

        // Tail locks
        tailRoot.position = SCNVector3(-0.82, 1.16, 0)
        for i in 0..<14 {
            let lock = GeometryKit3D.softCapsule(radius: 0.025, height: 0.55, material: maneMat)
            lock.position = SCNVector3(-0.04, -0.08, (Float(i) - 6.5) * 0.018)
            lock.eulerAngles.z = 0.85 + Float(i) * 0.015
            tailRoot.addChildNode(lock)
        }
        bodyRoot.addChildNode(tailRoot)

        // Slender legs
        let legOffsets: [(Float, Float, Bool)] = [
            (0.34, 0.105, true), (0.34, -0.105, true),
            (-0.38, 0.11, false), (-0.38, -0.11, false)
        ]
        for (x, z, front) in legOffsets {
            let root = SCNNode()
            root.position = SCNVector3(x, 0.98, z)
            let upperH: CGFloat = front ? 0.38 : 0.40
            let upper = GeometryKit3D.softCapsule(radius: 0.040, height: upperH, material: bodyMat)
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

        // English saddle + quilted pad (ranch neutrals)
        let pad = SCNNode(geometry: SCNBox(width: 0.34, height: 0.04, length: 0.38, chamferRadius: 0.02))
        pad.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.35, green: 0.42, blue: 0.48, alpha: 1), roughness: 0.55)
        pad.position = SCNVector3(0.04, 1.36, 0)
        bodyRoot.addChildNode(pad)
        let seat = SCNNode(geometry: SCNBox(width: 0.28, height: 0.08, length: 0.32, chamferRadius: 0.03))
        seat.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.38, green: 0.22, blue: 0.14, alpha: 1), roughness: 0.48)
        seat.position = SCNVector3(0.04, 1.42, 0)
        bodyRoot.addChildNode(seat)
        // Bridle straps
        let cheek = SCNNode(geometry: SCNBox(width: 0.02, height: 0.18, length: 0.01, chamferRadius: 0.005))
        cheek.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.32, green: 0.18, blue: 0.10, alpha: 1), roughness: 0.5)
        cheek.position = SCNVector3(0.50, 0.34, 0.08)
        neckNode.addChildNode(cheek)
        let cheek2 = cheek.clone()
        cheek2.position.z = -0.08
        neckNode.addChildNode(cheek2)

        addChildNode(bodyRoot)
        castsShadow = true
    }
}
