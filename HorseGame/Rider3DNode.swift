import SceneKit
import UIKit

/// Fashion / Ride and Rescue rider — real limbs, hands with fingers, face features.
final class Rider3DNode: SCNNode {
    private var look: PlayerLook
    private let hip = SCNNode()
    private let torso = SCNNode()
    private let head = SCNNode()
    private var hairRoot = SCNNode()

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
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        let hair = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        head.geometry?.firstMaterial = skin
        enumerateSkin(hip, skin)
        enumerateSkin(torso, skin)
        hairRoot.enumerateChildNodes { n, _ in n.geometry?.firstMaterial = hair }
        if let shirt = torso.childNode(withName: "shirt", recursively: false) {
            shirt.geometry?.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.52)
        }
        if let pants = hip.childNode(withName: "pants", recursively: false) {
            pants.geometry?.firstMaterial = Materials3D.satin(pantsColor(), roughness: 0.58)
        }
        rebuildHair()
    }

    private func enumerateSkin(_ root: SCNNode, _ mat: SCNMaterial) {
        root.enumerateChildNodes { n, _ in
            if n.name == "skinPart" { n.geometry?.firstMaterial = mat }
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

    private func build() {
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)

        let pants = GeometryKit3D.softCapsule(radius: 0.09, height: 0.28, material: Materials3D.satin(pantsColor(), roughness: 0.58))
        pants.name = "pants"
        pants.position = SCNVector3(0, -0.08, 0)
        hip.addChildNode(pants)

        for z in [-0.07, 0.07] as [Float] {
            // Continuous thigh volume wraps outside barrel — no ball joints, no limb clipping
            let thigh = GeometryKit3D.softCapsule(radius: 0.048, height: 0.28, material: Materials3D.satin(pantsColor(), roughness: 0.58))
            thigh.position = SCNVector3(0.06, -0.22, z * 1.15)
            thigh.eulerAngles.x = 0.95 * (z > 0 ? 1 : -1)
            thigh.eulerAngles.z = 0.22
            hip.addChildNode(thigh)
            let shin = GeometryKit3D.softCapsule(radius: 0.04, height: 0.2, material: Materials3D.satin(pantsColor(), roughness: 0.58))
            shin.position = SCNVector3(0.04, -0.2, 0)
            shin.eulerAngles.z = 0.35
            thigh.addChildNode(shin)
            let boot = GeometryKit3D.softCapsule(radius: 0.038, height: 0.2, material: Materials3D.satin(UIColor(red: 0.28, green: 0.16, blue: 0.10, alpha: 1), roughness: 0.48))
            boot.position = SCNVector3(0.06, -0.18, 0.02)
            shin.addChildNode(boot)
        }

        let shirt = GeometryKit3D.softCapsule(radius: 0.11, height: 0.32, material: Materials3D.satin(shirtColor(), roughness: 0.52))
        shirt.name = "shirt"
        shirt.position = SCNVector3(0, 0.24, 0)
        torso.addChildNode(shirt)

        for z in [-0.14, 0.14] as [Float] {
            let arm = GeometryKit3D.softCapsule(radius: 0.032, height: 0.24, material: skin)
            arm.name = "skinPart"
            arm.position = SCNVector3(0.04, 0.2, z)
            arm.eulerAngles.z = z > 0 ? 0.5 : -0.5
            arm.eulerAngles.x = 0.4
            torso.addChildNode(arm)
            let forearm = GeometryKit3D.softCapsule(radius: 0.028, height: 0.2, material: skin)
            forearm.name = "skinPart"
            forearm.position = SCNVector3(0.02, -0.2, 0)
            forearm.eulerAngles.x = 0.65
            arm.addChildNode(forearm)
            // Palm + fingers (fashion hands — not block/peg)
            let palm = SCNNode(geometry: SCNBox(width: 0.042, height: 0.055, length: 0.028, chamferRadius: 0.008))
            palm.name = "skinPart"
            palm.geometry?.firstMaterial = skin
            palm.position = SCNVector3(0.01, -0.13, 0.02)
            forearm.addChildNode(palm)
            for f in 0..<4 {
                let finger = GeometryKit3D.softCapsule(radius: 0.006, height: 0.032, material: skin)
                finger.name = "skinPart"
                finger.position = SCNVector3(0.0, -0.04, Float(f - 1) * 0.012)
                finger.eulerAngles.x = 0.25
                palm.addChildNode(finger)
            }
            let thumb = GeometryKit3D.softCapsule(radius: 0.007, height: 0.026, material: skin)
            thumb.name = "skinPart"
            thumb.position = SCNVector3(-0.02, -0.01, 0.02)
            thumb.eulerAngles.z = z > 0 ? -0.7 : 0.7
            palm.addChildNode(thumb)
        }
        torso.position = SCNVector3(0, 0.08, 0)
        hip.addChildNode(torso)

        // Soft oval head (not hard peg sphere silhouette)
        head.geometry = SCNSphere(radius: 0.095)
        head.geometry?.firstMaterial = skin
        head.scale = SCNVector3(0.92, 1.06, 0.88)
        head.position = SCNVector3(0, 0.46, 0)
        head.castsShadow = true
        torso.addChildNode(head)

        // Eyes with whites
        for z in [-0.032, 0.032] as [Float] {
            let white = SCNNode(geometry: SCNSphere(radius: 0.014))
            white.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.95, alpha: 1))
            white.position = SCNVector3(0.078, 0.01, z)
            head.addChildNode(white)
            let iris = SCNNode(geometry: SCNSphere(radius: 0.008))
            iris.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.18, green: 0.12, blue: 0.08, alpha: 1))
            iris.position = SCNVector3(0.088, 0.01, z)
            head.addChildNode(iris)
        }
        let nose = SCNNode(geometry: SCNSphere(radius: 0.014))
        nose.name = "skinPart"
        nose.geometry?.firstMaterial = skin
        nose.scale = SCNVector3(0.65, 0.85, 0.55)
        nose.position = SCNVector3(0.092, -0.012, 0)
        head.addChildNode(nose)
        let lips = SCNNode(geometry: SCNSphere(radius: 0.012))
        lips.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.72, green: 0.42, blue: 0.40, alpha: 1), roughness: 0.45)
        lips.scale = SCNVector3(1.2, 0.4, 0.55)
        lips.position = SCNVector3(0.085, -0.035, 0)
        head.addChildNode(lips)

        let helmet = SCNNode(geometry: SCNSphere(radius: 0.1))
        helmet.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1), roughness: 0.4)
        helmet.scale = SCNVector3(1.05, 0.82, 1.05)
        helmet.position = SCNVector3(0, 0.04, -0.01)
        head.addChildNode(helmet)

        hairRoot = SCNNode()
        head.addChildNode(hairRoot)
        rebuildHair()

        // Sit IN saddle — hips sunk so thighs wrap outside barrel (no limb clipping)
        position = SCNVector3(0.04, 1.40, 0)
        eulerAngles.x = 0.03
        addChildNode(hip)
    }

    private func rebuildHair() {
        hairRoot.childNodes.forEach { $0.removeFromParentNode() }
        let hairMat = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        let style = look.gender == .female ? look.girlHair.rawValue : look.boyHair.rawValue
        if look.gender == .female || style.contains("pony") {
            let crown = SCNNode(geometry: SCNSphere(radius: 0.055))
            crown.geometry?.firstMaterial = hairMat
            crown.position = SCNVector3(-0.02, 0.02, -0.06)
            hairRoot.addChildNode(crown)
            for i in 0..<10 {
                let lock = GeometryKit3D.softCapsule(radius: 0.02, height: 0.28, material: hairMat)
                lock.position = SCNVector3(-0.04 - Float(i) * 0.01, -0.08 - Float(i) * 0.02, -0.09)
                lock.eulerAngles.z = 0.9
                hairRoot.addChildNode(lock)
            }
        } else {
            let short = SCNNode(geometry: SCNSphere(radius: 0.095))
            short.geometry?.firstMaterial = hairMat
            short.scale = SCNVector3(1.02, 0.7, 1.0)
            short.position = SCNVector3(0, 0.02, -0.02)
            hairRoot.addChildNode(short)
        }
    }
}
