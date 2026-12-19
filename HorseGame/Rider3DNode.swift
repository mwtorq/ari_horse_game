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
        // v11: web Avatar bake — same mount as Game.mount (seat.add + y = -hipY)
        if BundledModel3D.hasRider, let bundled = BundledModel3D.node(named: "rider") {
            usedBundled = true
            bundled.name = "authoredRider"
            let hipY = Self.loadHipY()
            position = SCNVector3(0, -hipY, 0)
            eulerAngles = SCNVector3(0, 0, 0)
            addChildNode(bundled)
            // Soft hair volume accents — baked clothes untouched
            addHairAccents(to: bundled)
            return
        }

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
        let topY: Float = local ? 0.08 : (bmin.y + (bmax.y - bmin.y) * 0.92)
        let backX: Float = local ? -0.04 : (bmin.x + (bmax.x - bmin.x) * 0.35)
        for i in 0..<14 {
            let t = Float(i) / 13
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat(0.028 + (1 - t) * 0.02),
                height: CGFloat(0.14 + t * 0.22),
                material: mat,
                curve: 0.16
            )
            blade.position = SCNVector3(backX - t * 0.06, topY - t * 0.04, (t - 0.5) * 0.08)
            blade.eulerAngles = SCNVector3(Float(0.2), (t - 0.5) * 0.5, Float(0.85 + t * 0.4))
            blade.castsShadow = false
            hairRoot.addChildNode(blade)
        }
        // Soft fringe over brow
        for i in 0..<6 {
            let fringe = GeometryKit3D.taperedBlade(
                width: 0.022, height: 0.08, material: mat, curve: 0.08
            )
            fringe.position = SCNVector3(
                local ? 0.04 : (bmin.x + (bmax.x - bmin.x) * 0.72),
                topY - 0.02,
                (Float(i) - 2.5) * 0.028
            )
            fringe.eulerAngles.z = Float(-0.35)
            hairRoot.addChildNode(fringe)
        }
        if hairRoot.parent == nil { anchor.addChildNode(hairRoot) }
    }
}
