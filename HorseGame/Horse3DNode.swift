import SceneKit
import UIKit

/// Morgan horse — prefers authored `Models/morgan` mesh; procedural loft fallback.
final class Horse3DNode: SCNNode {
    private(set) var gait: Gait = .halt
    var headingYaw: Float = 0
    private var phase: Float = 0
    private var coat: MorganCoat
    private let bodyRoot = SCNNode()
    private let maneRoot = SCNNode()
    private let tailRoot = SCNNode()
    private var legNodes: [SCNNode] = []
    private var bodyMat: SCNMaterial!
    private var maneMat: SCNMaterial!
    private var usedBundled = false
    private(set) var seatAnchor = SCNNode()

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
        // Web-parity bake already carries HorseModel materials (vertex colors + maps).
        // Do not overwrite — that flattened the mesh to grey satin on device.
        if usedBundled { return }
        let colors = RanchPalette.coat(coat)
        bodyMat = Materials3D.coatSatin(colors.body)
        maneMat = Materials3D.matte(colors.mane, roughness: 0.72)
        bodyRoot.enumerateChildNodes { n, _ in
            if n.name == "coatPart" || n.name?.contains("coat") == true || n.geometry != nil {
                if n.name?.contains("mane") == true || n.name?.contains("tail") == true { return }
                n.geometry?.firstMaterial = bodyMat
            }
        }
        maneRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
        tailRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = maneMat }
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
            maneRoot.eulerAngles.z = sin(phase * 0.6) * 0.04
            tailRoot.eulerAngles.z = 0.55 + sin(phase * 0.75) * 0.1
        } else {
            for leg in legNodes { leg.eulerAngles.x = 0 }
            bodyRoot.position.y = 0
            tailRoot.eulerAngles.z = 0.55
        }
    }

    private func build() {
        let colors = RanchPalette.coat(coat)
        bodyMat = Materials3D.coatSatin(colors.body)
        maneMat = Materials3D.matte(colors.mane, roughness: 0.72)

        if let bundled = BundledModel3D.node(named: "morgan") {
            usedBundled = true
            bundled.name = "morganBundled"
            bundled.castsShadow = true
            bodyRoot.addChildNode(bundled)
            seatAnchor.name = "seatAnchor"
            // Normalize oversized imported meshes to ~2.1m length along X
            let (minV, maxV) = bundled.boundingBox
            let size = SCNVector3(maxV.x - minV.x, maxV.y - minV.y, maxV.z - minV.z)
            let longest = max(size.x, max(size.y, size.z))
            if longest > 3.5 {
                let s = 2.1 / longest
                bundled.scale = SCNVector3(s, s, s)
            }
            bundled.position.y -= bundled.boundingBox.min.y * bundled.scale.y

            if let baked = bundled.childNode(withName: "seatAnchor", recursively: true) {
                seatAnchor.position = bundled.convertPosition(baked.position, to: bodyRoot)
                baked.removeFromParentNode()
            } else if let seat = Self.loadSeatAnchor() {
                // v11 web HorseModel.seat (from seat_anchor.json)
                seatAnchor.position = SCNVector3(seat.x, seat.y, seat.z)
            } else {
                let minY = bundled.boundingBox.min.y * bundled.scale.y
                let maxY = bundled.boundingBox.max.y * bundled.scale.y
                let h = maxY - minY
                let cx = (bundled.boundingBox.min.x + bundled.boundingBox.max.x) * 0.5 * bundled.scale.x
                let cy = (minY + maxY) * 0.5
                seatAnchor.position = SCNVector3(cx - h * 0.02, cy - h * 0.02, 0)
            }
            bodyRoot.addChildNode(seatAnchor)
            // Horse-shaped contact AO (body + hoof pads — not a hard circle / green blob)
            let aoImg = TextureFactory3D.horseContactAO
            let ao = SCNNode(geometry: SCNPlane(width: 1.35, height: 2.15))
            let aoMat = SCNMaterial()
            aoMat.lightingModel = .constant
            aoMat.diffuse.contents = aoImg
            aoMat.transparent.contents = aoImg
            aoMat.transparencyMode = .aOne
            aoMat.writesToDepthBuffer = false
            ao.geometry?.firstMaterial = aoMat
            ao.eulerAngles.x = -.pi / 2
            ao.position = SCNVector3(0, 0.014, 0.05)
            ao.name = "hoofContactAO"
            addChildNode(ao)
            // Web HorseModel already includes western tack — skip procedural saddle pad
            addChildNode(bodyRoot)
            apply(coat: coat)
            castsShadow = true
            return
        }

        buildProceduralFallback(colors: colors)
    }

    private func buildProceduralFallback(colors: (body: UIColor, mane: UIColor, socks: Bool)) {
        let hoofMat = Materials3D.matte(UIColor(white: 0.12, alpha: 1), roughness: 0.92)
        let dense = GeometryKit3D.densify(Self.bodyCtrl, count: 80)
        let loftGeo = GeometryKit3D.loft(dense, radial: 48, material: bodyMat, capEnds: true)
        let loftNode = SCNNode(geometry: loftGeo)
        loftNode.name = "coatPart"
        loftNode.castsShadow = true
        bodyRoot.addChildNode(loftNode)

        let neckNode = SCNNode()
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

        for i in 0..<36 {
            let t = Float(i) / 35
            let card = GeometryKit3D.ribbonCard(width: CGFloat(0.018 + (1 - t) * 0.012), height: CGFloat(0.22 + t * 0.18), material: maneMat)
            card.position = SCNVector3(0.06 + t * 0.34, 0.18 - t * 0.04, (t - 0.5) * 0.14)
            card.eulerAngles.z = -0.45 - t * 0.55
            maneRoot.addChildNode(card)
        }
        neckNode.addChildNode(maneRoot)
        bodyRoot.addChildNode(neckNode)

        tailRoot.position = SCNVector3(-0.82, 1.16, 0)
        for i in 0..<32 {
            let card = GeometryKit3D.ribbonCard(width: CGFloat(0.02 + Float(i % 4) * 0.006), height: 0.5, material: maneMat)
            card.position = SCNVector3(-0.04, -0.08, (Float(i) - 15.5) * 0.012)
            card.eulerAngles.z = 0.85
            tailRoot.addChildNode(card)
        }
        bodyRoot.addChildNode(tailRoot)

        let legOffsets: [(Float, Float, Bool)] = [
            (0.34, 0.105, true), (0.34, -0.105, true),
            (-0.38, 0.11, false), (-0.38, -0.11, false)
        ]
        for (x, z, front) in legOffsets {
            let root = SCNNode()
            root.position = SCNVector3(x, 0.98, z)
            let upper = GeometryKit3D.softCapsule(radius: 0.042, height: front ? 0.38 : 0.40, material: bodyMat)
            upper.name = "coatPart"
            upper.position = SCNVector3(0, -0.20, 0)
            root.addChildNode(upper)
            let lower = GeometryKit3D.softCapsule(radius: 0.030, height: 0.34, material: bodyMat)
            lower.name = "coatPart"
            lower.position = SCNVector3(0, -0.40, 0)
            upper.addChildNode(lower)
            let hoof = SCNNode(geometry: SCNSphere(radius: 0.036))
            hoof.geometry?.firstMaterial = hoofMat
            hoof.scale = SCNVector3(1.15, 0.48, 1.35)
            hoof.position = SCNVector3(0, -0.20, 0.01)
            lower.addChildNode(hoof)
            bodyRoot.addChildNode(root)
            legNodes.append(root)
        }

        seatAnchor.position = SCNVector3(0.04, 1.42, 0)
        bodyRoot.addChildNode(seatAnchor)
        addChildNode(bodyRoot)
        castsShadow = true
    }

    private func attachSaddle() {
        // Fallback only — web HorseModel bake already includes western tack
        let leather = Materials3D.satin(UIColor(red: 0.29, green: 0.19, blue: 0.09, alpha: 1), roughness: 0.78)
        let pad = SCNNode(geometry: SCNBox(width: 0.36, height: 0.04, length: 0.22, chamferRadius: 0.015))
        pad.name = "saddlePad"
        pad.geometry?.firstMaterial = leather
        pad.position = SCNVector3(0, -0.08, 0)
        seatAnchor.addChildNode(pad)
    }

    private static func loadSeatAnchor() -> (x: Float, y: Float, z: Float)? {
        guard let url = Bundle.main.url(forResource: "seat_anchor", withExtension: "json", subdirectory: "Models")
            ?? Bundle.main.url(forResource: "seat_anchor", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let seat = json["seat"] as? [Double], seat.count >= 3 else { return nil }
        return (Float(seat[0]), Float(seat[1]), Float(seat[2]))
    }
}
