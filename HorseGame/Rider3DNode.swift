import SceneKit
import UIKit

/// Fashion-doll / Ride and Rescue rider proportions on horseback.
final class Rider3DNode: SCNNode {
    private var look: PlayerLook
    private let hip = SCNNode()
    private let torso = SCNNode()
    private let head = SCNNode()
    private var hairNode: SCNNode?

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
        rebuildMaterials()
    }

    private func rebuildMaterials() {
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        let hair = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        head.geometry?.firstMaterial = skin
        torso.childNode(withName: "arms", recursively: true)?.enumerateChildNodes { n, _ in
            if n.name == "skinPart" { n.geometry?.firstMaterial = skin }
        }
        hip.enumerateChildNodes { n, _ in
            if n.name == "skinPart" { n.geometry?.firstMaterial = skin }
        }
        hairNode?.geometry?.firstMaterial = hair
        // Shirt / pants from look catalogs (ranch neutrals fallback)
        if let shirt = torso.childNode(withName: "shirt", recursively: false) {
            shirt.geometry?.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.55)
        }
        if let pants = hip.childNode(withName: "pants", recursively: false) {
            pants.geometry?.firstMaterial = Materials3D.satin(pantsColor(), roughness: 0.6)
        }
    }

    private func shirtColor() -> UIColor {
        switch look.shirt {
        case .redPlaid: return UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1)
        case .bluePlaid: return UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1)
        case .rearingTee, .meadowTee: return UIColor(red: 0.85, green: 0.82, blue: 0.74, alpha: 1)
        case .horseSweater: return UIColor(red: 0.45, green: 0.38, blue: 0.32, alpha: 1)
        case .navyQuilt, .showJacket: return UIColor(red: 0.16, green: 0.24, blue: 0.42, alpha: 1)
        }
    }

    private func pantsColor() -> UIColor {
        switch look.pants {
        case .westernJeans, .jeanShorts: return UIColor(red: 0.28, green: 0.38, blue: 0.55, alpha: 1)
        case .englishJods, .showBreeches: return UIColor(red: 0.72, green: 0.62, blue: 0.45, alpha: 1)
        case .workKhaki: return UIColor(red: 0.55, green: 0.48, blue: 0.32, alpha: 1)
        }
    }

    private func build() {
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)

        hip.position = SCNVector3(0, 0, 0)
        let pants = SCNNode(geometry: SCNCapsule(capRadius: 0.09, height: 0.32))
        pants.name = "pants"
        pants.geometry?.firstMaterial = Materials3D.satin(pantsColor(), roughness: 0.6)
        pants.position = SCNVector3(0, -0.12, 0)
        hip.addChildNode(pants)

        for z in [-0.07, 0.07] as [Float] {
            let thigh = SCNNode(geometry: SCNCapsule(capRadius: 0.045, height: 0.28))
            thigh.name = "skinPart"
            thigh.geometry?.firstMaterial = skin
            thigh.position = SCNVector3(0.02, -0.28, z)
            thigh.eulerAngles.x = 0.55 * (z > 0 ? 1 : -1)
            hip.addChildNode(thigh)
            let boot = SCNNode(geometry: SCNCapsule(capRadius: 0.04, height: 0.22))
            boot.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.32, green: 0.18, blue: 0.10, alpha: 1), roughness: 0.5)
            boot.position = SCNVector3(0.05, -0.22, 0)
            thigh.addChildNode(boot)
        }

        let shirt = SCNNode(geometry: SCNCapsule(capRadius: 0.11, height: 0.36))
        shirt.name = "shirt"
        shirt.geometry?.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.55)
        shirt.position = SCNVector3(0, 0.22, 0)
        torso.addChildNode(shirt)

        let arms = SCNNode()
        arms.name = "arms"
        for z in [-0.14, 0.14] as [Float] {
            let arm = SCNNode(geometry: SCNCapsule(capRadius: 0.035, height: 0.34))
            arm.name = "skinPart"
            arm.geometry?.firstMaterial = skin
            arm.position = SCNVector3(0.02, 0.18, z)
            arm.eulerAngles.z = z > 0 ? 0.35 : -0.35
            arms.addChildNode(arm)
        }
        torso.addChildNode(arms)
        torso.position = SCNVector3(0, 0.08, 0)
        hip.addChildNode(torso)

        head.geometry = SCNSphere(radius: 0.095)
        head.geometry?.firstMaterial = skin
        head.position = SCNVector3(0, 0.42, 0)
        torso.addChildNode(head)

        let hair = SCNNode(geometry: SCNSphere(radius: 0.105))
        hair.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        hair.scale = SCNVector3(1.05, 1.15, 1.0)
        hair.position = SCNVector3(0, 0.04, -0.01)
        hairNode = hair
        head.addChildNode(hair)

        // Soft facial features
        for z in [-0.035, 0.035] as [Float] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.012))
            eye.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.08, alpha: 1))
            eye.position = SCNVector3(0.08, 0.01, z)
            head.addChildNode(eye)
        }

        position = SCNVector3(0.02, 1.28, 0)
        addChildNode(hip)
    }
}
