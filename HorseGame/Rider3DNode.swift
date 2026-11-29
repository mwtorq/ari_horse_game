import SceneKit
import UIKit

/// Fashion rider — prefers authored web-parity `Models/rider` (Avatar ride pose); procedural fallback.
final class Rider3DNode: SCNNode {
    private var look: PlayerLook
    private let hip = SCNNode()
    private let torso = SCNNode()
    private let head = SCNNode()
    private var hairRoot = SCNNode()
    private var usedBundled = false

    init(look: PlayerLook) {
        self.look = look
        super.init()
        name = "rider3d"
        build()
        apply(look: look)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func apply(look: PlayerLook) {
        self.look = look
        // Web-parity bake already carries ranch plaid/jeans materials — keep as authored.
        if usedBundled { return }
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        head.geometry?.firstMaterial = skin
        if let shirt = torso.childNode(withName: "shirt", recursively: false) {
            shirt.geometry?.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.52)
        }
        if let pants = hip.childNode(withName: "pants", recursively: false) {
            pants.geometry?.firstMaterial = Materials3D.satin(pantsColor(), roughness: 0.58)
        }
    }

    private func shirtColor() -> UIColor {
        switch look.shirt {
        case .redPlaid: return UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1)
        case .bluePlaid: return UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1)
        case .rearingTee, .meadowTee: return UIColor(red: 0.85, green: 0.82, blue: 0.74, alpha: 1)
        case .horseSweater: return UIColor(red: 0.45, green: 0.38, blue: 0.32, alpha: 1)
        case .navyQuilt, .showJacket: return UIColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1)
        }
    }

    private func pantsColor() -> UIColor {
        switch look.pants {
        case .westernJeans, .jeanShorts: return UIColor(red: 0.28, green: 0.38, blue: 0.55, alpha: 1)
        case .englishJods, .showBreeches: return UIColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 1)
        case .workKhaki: return UIColor(red: 0.55, green: 0.48, blue: 0.32, alpha: 1)
        }
    }

    private static func loadHipY() -> Float {
        guard let url = Bundle.main.url(forResource: "seat_anchor", withExtension: "json", subdirectory: "Models")
            ?? Bundle.main.url(forResource: "seat_anchor", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let hipY = json["hipY"] as? Double else { return 1.06 }
        return Float(hipY)
    }

    private func build() {
        // Diagnostic: plain capsule rider — isolates USDZ/material chrome.
        if SimDiagGate.riderCapsule {
            usedBundled = false
            let mat = SCNMaterial()
            mat.lightingModel = .lambert
            mat.diffuse.contents = UIColor(red: 0.55, green: 0.42, blue: 0.32, alpha: 1)
            mat.metalness.contents = NSNumber(value: 0.0)
            mat.roughness.contents = NSNumber(value: 0.9)
            let body = SCNNode(geometry: SCNCapsule(capRadius: 0.12, height: 0.9))
            body.name = "diagRiderCapsule"
            body.geometry?.firstMaterial = mat
            body.position = SCNVector3(0, 0.45, 0)
            addChildNode(body)
            position = SCNVector3(0, -Self.loadHipY(), 0)
            NSLog("[sim-diag] RiderCapsule — plain lambert capsule")
            return
        }
        // Authored rider USDZ is ~9MB. Sync SCNScene(url:) + albedo during
        // OpeningApartment3D.init / ranch mount blocked UIApplication launch
        // (simctl hung on opening in 46310122902). Defer past the current
        // runloop so didFinishLaunching can return; first frame stays light.
        if BundledModel3D.hasRider {
            let hipY = Self.loadHipY()
            position = SCNVector3(0, -hipY, 0)
            eulerAngles = SCNVector3(0, 0, 0)
            DispatchQueue.main.async { [weak self] in
                self?.attachAuthoredRiderIfNeeded()
            }
            return
        }
        buildProceduralFallback()
    }

    private func attachAuthoredRiderIfNeeded() {
        guard !usedBundled else { return }
        guard let bundled = BundledModel3D.node(named: "rider") else {
            buildProceduralFallback()
            return
        }
        usedBundled = true
        bundled.name = "authoredRider"
        let (mn, mx) = bundled.boundingBox
        let tall = max(0.001, (mx.y - mn.y) * max(bundled.scale.y, 0.001))
        if tall > 2.2 || tall < 1.0 {
            let s = 1.65 / tall
            bundled.scale = SCNVector3(s, s, s)
        }
        addChildNode(bundled)
        // Prefer authored albedo when present — OBJ fallback looked bark/skeletal.
        if let albedo = BundledModel3D.riderAlbedo {
            bundled.enumerateChildNodes { node, _ in
                guard let geo = node.geometry else { return }
                for mat in geo.materials {
                    mat.lightingModel = .physicallyBased
                    mat.diffuse.contents = albedo
                    mat.roughness.contents = NSNumber(value: 0.72)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
            }
            if let geo = bundled.geometry {
                for mat in geo.materials {
                    mat.lightingModel = .physicallyBased
                    mat.diffuse.contents = albedo
                    mat.roughness.contents = NSNumber(value: 0.72)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
            }
        }
        addHairAccents(to: bundled)
        addBootCuffAccents(to: bundled)
        // Re-apply after deferred attach — callers often polish before USDZ lands.
        HorseTalesRiderLook3D.apply(on: self, look: look)
        if SimDiagGate.riderBlinn {
            // Scene may be nil here; ImmersiveGameController also applies with scene.
            SimDiagGate.applyRiderBlinn(on: self, scene: self.scene)
        }
    }

    private func buildProceduralFallback() {
        // Fallback procedural astride
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        let pantsMat = Materials3D.satin(pantsColor(), roughness: 0.58)
        let shirtMat = Materials3D.satin(shirtColor(), roughness: 0.52)
        let pants = GeometryKit3D.softCapsule(radius: 0.1, height: 0.22, material: pantsMat)
        pants.name = "pants"
        hip.addChildNode(pants)
        for zSign in [-1, 1] as [Float] {
            let thigh = GeometryKit3D.softCapsule(radius: 0.052, height: 0.36, material: pantsMat)
            thigh.position = SCNVector3(0.04, -0.16, zSign * 0.2)
            thigh.eulerAngles.x = zSign * 0.85
            thigh.eulerAngles.z = 0.55
            // Lower leg tucked astride
            let shin = GeometryKit3D.softCapsule(radius: 0.038, height: 0.28, material: pantsMat)
            shin.position = SCNVector3(0.02, -0.28, zSign * 0.02)
            shin.eulerAngles.x = zSign * -0.35
            thigh.addChildNode(shin)
            hip.addChildNode(thigh)
        }
        let shirt = GeometryKit3D.softCapsule(radius: 0.11, height: 0.34, material: shirtMat)
        shirt.name = "shirt"
        shirt.position = SCNVector3(0.03, 0.22, 0)
        torso.addChildNode(shirt)
        torso.position = SCNVector3(0, 0.02, 0)
        hip.addChildNode(torso)
        head.geometry = SCNSphere(radius: 0.095)
        head.geometry?.firstMaterial = skin
        head.position = SCNVector3(0.06, 0.44, 0)
        torso.addChildNode(head)
        addHairAccents(to: head, local: true)
        position = SCNVector3(0, 0.02, 0)
        addChildNode(hip)
    }

    /// Ponytail / fringe ribbons — HT character read without rebinding bake.
    private func addHairAccents(to anchor: SCNNode, local: Bool = false) {
        let hairCol = RanchPalette.hair(look.hairColor)
        let mat = Materials3D.matte(hairCol, roughness: 0.7)
        mat.isDoubleSided = true
        hairRoot.name = "hairRoot"
        hairRoot.childNodes.forEach { $0.removeFromParentNode() }
        let (bmin, bmax) = anchor.boundingBox
        // Clamp against runaway import BB (tiny head / stretched hair in sim ranch.png).
        let topY: Float = local ? 0.08 : min(1.55, max(0.9, (bmin.y + (bmax.y - bmin.y) * 0.92) * max(anchor.scale.y, 0.001)))
        let backX: Float = local ? -0.04 : min(0.25, max(-0.35, (bmin.x + (bmax.x - bmin.x) * 0.35) * max(anchor.scale.x, 0.001)))
        // Denser ponytail volume (B12 storyboard hair)
        for i in 0..<22 {
            let t = Float(i) / 21
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.026 + (1 - t) * 0.024),
                height: CGFloat(0.13 + t * 0.26),
                material: mat,
                curve: 0.15 + t * 0.05
            )
            blade.position = SCNVector3(
                backX - t * 0.07,
                topY - t * 0.045,
                (t - 0.5) * 0.09 + Float(i % 3) * 0.008
            )
            blade.eulerAngles = SCNVector3(Float(0.18), (t - 0.5) * 0.55, Float(0.8 + t * 0.45))
            blade.castsShadow = false
            hairRoot.addChildNode(blade)
        }
        // Soft fringe over brow
        for i in 0..<8 {
            let fringe = GeometryKit3D.taperedBlade(
                width: 0.02, height: 0.085, material: mat, curve: 0.09
            )
            fringe.position = SCNVector3(
                local ? 0.04 : (bmin.x + (bmax.x - bmin.x) * 0.72),
                topY - 0.015,
                (Float(i) - 3.5) * 0.026
            )
            fringe.eulerAngles.z = Float(-0.38)
            hairRoot.addChildNode(fringe)
        }
        // Soft riding helmet shell accent — R&R / storyboard read (does not rebind bake)
        let helm = SCNNode(geometry: SCNSphere(radius: 0.11))
        helm.name = "helmetAccent"
        helm.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.14, green: 0.18, blue: 0.16, alpha: 1),
            roughness: 0.45,
            metalness: 0.08
        )
        helm.scale = SCNVector3(1.05, 0.72, 1.1)
        helm.position = SCNVector3(
            local ? 0.02 : (bmin.x + (bmax.x - bmin.x) * 0.62),
            topY + 0.04,
            0
        )
        hairRoot.addChildNode(helm)
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.13, height: 0.025))
        brim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        brim.position = SCNVector3(helm.position.x + 0.02, helm.position.y - 0.05, helm.position.z)
        hairRoot.addChildNode(brim)
        if hairRoot.parent == nil { anchor.addChildNode(hairRoot) }
    }

    /// Soft boot cuff accents on authored rider — R&R long boots (B12)
    private func addBootCuffAccents(to anchor: SCNNode) {
        let leather = Materials3D.satin(UIColor(red: 0.22, green: 0.14, blue: 0.08, alpha: 1), roughness: 0.65)
        let (bmin, bmax) = anchor.boundingBox
        for zSign: Float in [-1, 1] {
            let cuff = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.18))
            cuff.name = "bootAccent"
            cuff.geometry?.firstMaterial = leather
            cuff.position = SCNVector3(
                (bmin.x + bmax.x) * 0.5,
                bmin.y + (bmax.y - bmin.y) * 0.12,
                zSign * (bmax.z - bmin.z) * 0.12
            )
            anchor.addChildNode(cuff)
        }
    }
}
