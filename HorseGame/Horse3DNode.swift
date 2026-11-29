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
            if longest > 2.8 || longest < 1.2 {
                let s = 2.1 / max(longest, 0.001)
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
            // Soft eye accents + crest mane ribbons (photo maps) — keep baked coat intact
            addEyeAccents(to: bodyRoot, around: bundled)
            addCrestMane(to: bodyRoot, around: bundled)
            addTailAccentRibbons(to: bodyRoot, around: bundled)
            softCoatAO(on: bundled)
            // Horse-shaped contact AO (body + hoof pads — not a hard circle / green blob)
            let aoImg = TextureFactory3D.horseContactAO
            let ao = SCNNode(geometry: SCNPlane(width: 1.85, height: 2.9))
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

        // Photo mane strands (tapered blades) — denser HT crest
        if let hairImg = Self.morganTex("Hair12Main2k") ?? BundledModel3D.texture(named: "morgan_hair") {
            maneMat.diffuse.contents = hairImg
            maneMat.lightingModel = .lambert
        }
        for i in 0..<48 {
            let t = Float(i) / 47
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.016 + (1 - t) * 0.014),
                height: CGFloat(0.24 + t * 0.22),
                material: maneMat,
                curve: 0.14
            )
            blade.position = SCNVector3(0.06 + t * 0.34, 0.18 - t * 0.04, (t - 0.5) * 0.16)
            blade.eulerAngles.z = -0.45 - t * 0.55
            blade.eulerAngles.y = (t - 0.5) * 0.35
            maneRoot.addChildNode(blade)
        }
        neckNode.addChildNode(maneRoot)
        bodyRoot.addChildNode(neckNode)

        // Soft eyes on procedural head
        addProceduralEyes(to: neckNode)

        tailRoot.position = SCNVector3(-0.82, 1.16, 0)
        for i in 0..<40 {
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.018 + Float(i % 4) * 0.006),
                height: 0.52,
                material: maneMat,
                curve: 0.1
            )
            blade.position = SCNVector3(-0.04, -0.08, (Float(i) - 19.5) * 0.011)
            blade.eulerAngles.z = 0.85
            tailRoot.addChildNode(blade)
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

    private static func morganTex(_ name: String) -> UIImage? {
        BundledModel3D.texture(named: name, subdirectory: "morgan_tex")
            ?? BundledModel3D.texture(named: name)
    }

    /// Glossy eye spheres with photo iris — HT facial read without rebinding baked coat.
    private func addEyeAccents(to root: SCNNode, around mesh: SCNNode) {
        let (bmin, bmax) = mesh.boundingBox
        let sx = mesh.scale.x
        let sy = mesh.scale.y
        let sz = mesh.scale.z
        let headX = bmax.x * sx * 0.82
        let headY = (bmin.y + (bmax.y - bmin.y) * 0.72) * sy
        let eyeZ = (bmax.z - bmin.z) * sz * 0.12
        let eyeImg = Self.morganTex("eye_texture")
        let sclera = SCNMaterial()
        sclera.lightingModel = .physicallyBased
        sclera.diffuse.contents = eyeImg ?? UIColor(white: 0.92, alpha: 1)
        sclera.roughness.contents = NSNumber(value: 0.18)
        sclera.metalness.contents = NSNumber(value: 0.05)
        for zSign: Float in [-1, 1] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.032))
            eye.name = "eyeAccent"
            eye.geometry?.firstMaterial = sclera
            eye.position = SCNVector3(headX, headY, zSign * max(0.06, eyeZ))
            eye.scale = SCNVector3(1.0, 0.85, 1.1)
            root.addChildNode(eye)
        }
    }

    /// Crest mane ribbons using Hair12 photo map — densifies sparse kit mane.
    private func addCrestMane(to root: SCNNode, around mesh: SCNNode) {
        let hairImg = Self.morganTex("Hair12Main2k") ?? BundledModel3D.texture(named: "morgan_hair")
        let mat = Materials3D.matte(RanchPalette.coat(coat).mane, roughness: 0.78, map: hairImg)
        mat.isDoubleSided = true
        let (bmin, bmax) = mesh.boundingBox
        // Guard runaway densify/import scales — BB*scale wing stretch (sim ranch.png).
        let sx = Self.saneAxisScale(mesh.scale.x, minV: bmin.x, maxV: bmax.x, target: 2.2)
        let sy = Self.saneAxisScale(mesh.scale.y, minV: bmin.y, maxV: bmax.y, target: 2.2)
        let sz = Self.saneAxisScale(mesh.scale.z, minV: bmin.z, maxV: bmax.z, target: 0.9)
        let crestY = min(2.4, max(0.8, (bmin.y + (bmax.y - bmin.y) * 0.78) * sy))
        maneRoot.name = "crestManeRoot"
        // Denser crest ribbons (B12 storyboard mane volume)
        for i in 0..<42 {
            let t = Float(i) / 41
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.035 + (1 - t) * 0.035),
                height: CGFloat(0.16 + t * 0.32),
                material: mat,
                curve: 0.13 + (t * 0.04)
            )
            blade.name = "crestMane"
            let zJitter = ((Float(i % 5) - 2) * 0.012) * sz
            blade.position = SCNVector3(
                (bmin.x + (bmax.x - bmin.x) * (0.52 + t * 0.32)) * sx,
                crestY - t * 0.09 * sy,
                (t - 0.5) * 0.07 * sz + zJitter
            )
            blade.eulerAngles = SCNVector3(Float(0.12 + t * 0.08), (t - 0.5) * 0.45, Float(-0.5 - t * 0.4))
            blade.castsShadow = false
            maneRoot.addChildNode(blade)
        }
        // Soft ear tips — HT head read without rebinding bake
        let earMat = Materials3D.coatSatin(RanchPalette.coat(coat).body)
        for zSign: Float in [-1, 1] {
            let ear = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.045, height: 0.12))
            ear.name = "earAccent"
            ear.geometry?.firstMaterial = earMat
            ear.position = SCNVector3(
                (bmin.x + (bmax.x - bmin.x) * 0.78) * sx,
                crestY + 0.08 * sy,
                zSign * 0.08 * sz
            )
            ear.eulerAngles = SCNVector3(zSign * 0.15, 0, Float(-0.35))
            root.addChildNode(ear)
        }
        // Soft fetlock tufts — R&R lower-leg hair without rebinding bake (B12)
        let fetlockMat = Materials3D.matte(RanchPalette.coat(coat).mane, roughness: 0.8)
        fetlockMat.isDoubleSided = true
        let legHints: [(Float, Float, Float)] = [
            (0.35, 0.12, 0.18), (0.35, 0.12, -0.18),
            (-0.45, 0.12, 0.16), (-0.45, 0.12, -0.16)
        ]
        for (lx, ly, lz) in legHints {
            for j in 0..<4 {
                let tuft = GeometryKit3D.taperedBlade(
                    width: 0.025, height: CGFloat(0.08 + Float(j) * 0.02),
                    material: fetlockMat, curve: 0.1
                )
                tuft.name = "fetlockAccent"
                tuft.position = SCNVector3(
                    (bmin.x + (bmax.x - bmin.x) * (0.5 + lx * 0.15)) * sx,
                    (bmin.y + ly) * sy,
                    lz * sz
                )
                tuft.eulerAngles = SCNVector3(0.2, Float(j) * 0.7, 0.9)
                root.addChildNode(tuft)
            }
        }
        if maneRoot.parent == nil { root.addChildNode(maneRoot) }
    }

    private func addProceduralEyes(to neck: SCNNode) {
        let eyeImg = Self.morganTex("eye_texture")
        let mat = SCNMaterial()
        mat.lightingModel = .physicallyBased
        mat.diffuse.contents = eyeImg ?? UIColor(white: 0.92, alpha: 1)
        mat.roughness.contents = NSNumber(value: 0.2)
        for zSign: Float in [-1, 1] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.028))
            eye.name = "eyeAccent"
            eye.geometry?.firstMaterial = mat
            eye.position = SCNVector3(0.58, 0.48, zSign * 0.09)
            eye.scale = SCNVector3(1.0, 0.85, 1.05)
            neck.addChildNode(eye)
        }
    }


    /// Soft tail ribbons — denser dock volume (B12 storyboard)
    private func addTailAccentRibbons(to root: SCNNode, around mesh: SCNNode) {
        let hairImg = Self.morganTex("Hair12Main2k") ?? BundledModel3D.texture(named: "morgan_hair")
        let mat = Materials3D.matte(RanchPalette.coat(coat).mane, roughness: 0.78, map: hairImg)
        mat.isDoubleSided = true
        let (bmin, bmax) = mesh.boundingBox
        let sx = mesh.scale.x
        let sy = mesh.scale.y
        let sz = mesh.scale.z
        let dockX = bmin.x * sx * 0.92
        let dockY = (bmin.y + (bmax.y - bmin.y) * 0.55) * sy
        for i in 0..<18 {
            let t = Float(i) / 17
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.04 + (1 - t) * 0.03),
                height: CGFloat(0.25 + t * 0.45),
                material: mat,
                curve: 0.18
            )
            blade.name = "tailAccentRibbon"
            blade.position = SCNVector3(dockX - t * 0.15 * sx, dockY - t * 0.25 * sy, (t - 0.5) * 0.08 * sz)
            blade.eulerAngles = SCNVector3(Float(0.4 + t * 0.5), (t - 0.5) * 0.3, Float(0.2))
            blade.castsShadow = false
            root.addChildNode(blade)
        }
    }

    /// Keep accent placement inside a horse-sized AABB even when import scale/BB is wrong.
    private static func saneAxisScale(_ scale: Float, minV: Float, maxV: Float, target: Float) -> Float {
        let span = abs(maxV - minV) * abs(scale)
        if span <= 0.001 { return scale }
        if span > target * 1.35 {
            return scale * (target / span)
        }
        return scale
    }

    /// Soft AO / normal from morgan_tex — never replaces baked diffuse (avoids grey satin).
    private func softCoatAO(on mesh: SCNNode) {
        let ao = Self.morganTex("HorseMain2k00AO00")
        let nrm = Self.morganTex("HorseMain2k00Norm00")
        guard ao != nil || nrm != nil else { return }
        mesh.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if let ao { mat.ambientOcclusion.contents = ao }
                if let nrm, mat.normal.contents == nil { mat.normal.contents = nrm }
                mat.roughness.contents = NSNumber(value: 0.92)
                mat.metalness.contents = NSNumber(value: 0.0)
            }
        }
    }
}
