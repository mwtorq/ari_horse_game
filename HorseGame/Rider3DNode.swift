import SceneKit
import UIKit

/// Fashion / Ride and Rescue rider — slender connected proportions on horseback.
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

        let pants = GeometryKit3D.softCapsule(radius: 0.085, height: 0.30, material: Materials3D.satin(pantsColor(), roughness: 0.58))
        pants.name = "pants"
        pants.position = SCNVector3(0, -0.10, 0)
        hip.addChildNode(pants)

        for z in [-0.065, 0.065] as [Float] {
            let thigh = GeometryKit3D.softCapsule(radius: 0.042, height: 0.26, material: skin)
            thigh.name = "skinPart"
            thigh.position = SCNVector3(0.02, -0.26, z)
            thigh.eulerAngles.x = 0.65 * (z > 0 ? 1 : -1)
            hip.addChildNode(thigh)
            let boot = GeometryKit3D.softCapsule(radius: 0.038, height: 0.24, material: Materials3D.satin(UIColor(red: 0.28, green: 0.16, blue: 0.10, alpha: 1), roughness: 0.48))
            boot.position = SCNVector3(0.06, -0.22, 0)
            thigh.addChildNode(boot)
        }

        let shirt = GeometryKit3D.softCapsule(radius: 0.105, height: 0.34, material: Materials3D.satin(shirtColor(), roughness: 0.52))
        shirt.name = "shirt"
        shirt.position = SCNVector3(0, 0.22, 0)
        torso.addChildNode(shirt)

        for z in [-0.13, 0.13] as [Float] {
            let arm = GeometryKit3D.softCapsule(radius: 0.032, height: 0.32, material: skin)
            arm.name = "skinPart"
            arm.position = SCNVector3(0.04, 0.18, z)
            arm.eulerAngles.z = z > 0 ? 0.45 : -0.45
            arm.eulerAngles.x = 0.25
            torso.addChildNode(arm)
        }
        torso.position = SCNVector3(0, 0.08, 0)
        hip.addChildNode(torso)

        head.geometry = SCNSphere(radius: 0.092)
        head.geometry?.firstMaterial = skin
        head.position = SCNVector3(0, 0.44, 0)
        head.castsShadow = true
        torso.addChildNode(head)

        // Soft features
        for z in [-0.032, 0.032] as [Float] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.011))
            eye.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.08, alpha: 1))
            eye.position = SCNVector3(0.078, 0.01, z)
            head.addChildNode(eye)
        }
        let nose = SCNNode(geometry: SCNSphere(radius: 0.012))
        nose.name = "skinPart"
        nose.geometry?.firstMaterial = skin
        nose.scale = SCNVector3(0.7, 0.9, 0.6)
        nose.position = SCNVector3(0.09, -0.01, 0)
        head.addChildNode(nose)

        // Helmet (navy — ranch / English look)
        let helmet = SCNNode(geometry: SCNSphere(radius: 0.098))
        helmet.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1), roughness: 0.4)
        helmet.scale = SCNVector3(1.05, 0.85, 1.05)
        helmet.position = SCNVector3(0, 0.04, -0.01)
        head.addChildNode(helmet)

        hairRoot = SCNNode()
        head.addChildNode(hairRoot)
        rebuildHair()

        position = SCNVector3(0.04, 1.30, 0)
        addChildNode(hip)
    }

    private func rebuildHair() {
        hairRoot.childNodes.forEach { $0.removeFromParentNode() }
        let hairMat = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        let style = look.gender == .female ? look.girlHair.rawValue : look.boyHair.rawValue
        // Ponytail / long volume behind helmet
        if look.gender == .female || style.contains("pony") {
            let crown = SCNNode(geometry: SCNSphere(radius: 0.06))
            crown.geometry?.firstMaterial = hairMat
            crown.position = SCNVector3(-0.02, 0.02, -0.06)
            hairRoot.addChildNode(crown)
            for i in 0..<8 {
                let lock = GeometryKit3D.softCapsule(radius: 0.022, height: 0.28, material: hairMat)
                lock.position = SCNVector3(-0.04 - Float(i) * 0.01, -0.08 - Float(i) * 0.02, -0.08)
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
