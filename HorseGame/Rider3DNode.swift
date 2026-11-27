import SceneKit
import UIKit

/// Fashion rider — authored `Models/rider` (KayKit Sit_Chair baked astride); procedural fallback only.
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
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        let hair = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        if usedBundled {
            enumerateChildNodes { n, _ in
                guard let geo = n.geometry else { return }
                let nm = (n.name ?? "").lowercased()
                if nm.contains("hair") {
                    geo.firstMaterial = hair
                } else if nm.contains("leg") || nm.contains("boot") {
                    geo.firstMaterial = Materials3D.satin(pantsColor(), roughness: 0.58)
                } else if nm.contains("body") || nm.contains("arm") || nm.contains("chest") || nm.contains("rogue") || nm.contains("torso") {
                    geo.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.52)
                } else if nm.contains("head") {
                    geo.firstMaterial = skin
                } else if let albedo = BundledModel3D.texture(named: "rider_albedo") {
                    let m = SCNMaterial()
                    m.lightingModel = .physicallyBased
                    m.diffuse.contents = albedo
                    m.roughness.contents = 0.7
                    m.metalness.contents = 0.02
                    m.multiply.contents = UIColor(red: 0.92, green: 0.78, blue: 0.68, alpha: 1)
                    geo.firstMaterial = m
                } else {
                    geo.firstMaterial = Materials3D.satin(shirtColor(), roughness: 0.55)
                }
            }
            return
        }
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
        // v10: prefer authored baked seated rider (connected mesh, face, hair, clothes)
        if BundledModel3D.hasRider, let bundled = BundledModel3D.node(named: "rider") {
            usedBundled = true
            bundled.name = "authoredRider"
            // Pelvis-at-origin bake — slight sink into saddle
            bundled.position = SCNVector3(0, -0.02, 0)
            bundled.eulerAngles.x = 0.05
            // Fit width to typical Morgan flanks (~0.9–1.1×)
            let (minV, maxV) = bundled.boundingBox
            let width = maxV.z - minV.z
            if width > 0.01 && width < 0.55 {
                let zScale = min(1.35, 0.62 / width)
                bundled.scale = SCNVector3(1, 1, zScale)
            }
            if let albedo = BundledModel3D.texture(named: "rider_albedo") {
                bundled.enumerateChildNodes { n, _ in
                    guard let geo = n.geometry else { return }
                    let m = SCNMaterial()
                    m.lightingModel = .physicallyBased
                    m.diffuse.contents = albedo
                    m.roughness.contents = 0.7
                    m.metalness.contents = 0.02
                    m.multiply.contents = UIColor(red: 0.92, green: 0.78, blue: 0.68, alpha: 1)
                    geo.firstMaterial = m
                }
            }
            addChildNode(bundled)
            position = SCNVector3(0, 0.02, 0)
            return
        }

        // Fallback procedural astride (should not ship as primary)
        let skin = Materials3D.satin(RanchPalette.skin(look.skin), roughness: 0.48)
        let pantsMat = Materials3D.satin(pantsColor(), roughness: 0.58)
        let shirtMat = Materials3D.satin(shirtColor(), roughness: 0.52)
        let bootMat = Materials3D.satin(UIColor(red: 0.22, green: 0.12, blue: 0.08, alpha: 1), roughness: 0.5)

        let pants = GeometryKit3D.softCapsule(radius: 0.1, height: 0.22, material: pantsMat)
        pants.name = "pants"
        pants.position = SCNVector3(0, -0.02, 0)
        hip.addChildNode(pants)

        for zSign in [-1, 1] as [Float] {
            let thigh = GeometryKit3D.softCapsule(radius: 0.052, height: 0.36, material: pantsMat)
            thigh.name = "thigh"
            thigh.position = SCNVector3(0.04, -0.16, zSign * 0.2)
            thigh.eulerAngles.x = zSign * 0.85
            thigh.eulerAngles.z = 0.55
            hip.addChildNode(thigh)

            let shin = GeometryKit3D.softCapsule(radius: 0.042, height: 0.28, material: pantsMat)
            shin.name = "shin"
            shin.position = SCNVector3(0.04, -0.2, zSign * 0.05)
            shin.eulerAngles.x = -zSign * 0.25
            shin.eulerAngles.z = 0.35
            thigh.addChildNode(shin)

            let boot = GeometryKit3D.softCapsule(radius: 0.04, height: 0.16, material: bootMat)
            boot.name = "boot"
            boot.position = SCNVector3(0.05, -0.16, 0.02)
            boot.eulerAngles.z = 0.2
            shin.addChildNode(boot)
        }

        let shirt = GeometryKit3D.softCapsule(radius: 0.11, height: 0.34, material: shirtMat)
        shirt.name = "shirt"
        shirt.position = SCNVector3(0.03, 0.22, 0)
        shirt.eulerAngles.z = -0.16
        torso.addChildNode(shirt)

        for zSign in [-1, 1] as [Float] {
            let arm = GeometryKit3D.softCapsule(radius: 0.032, height: 0.22, material: shirtMat)
            arm.name = "skinPart"
            arm.position = SCNVector3(0.1, 0.28, zSign * 0.12)
            arm.eulerAngles.x = zSign * 0.15
            arm.eulerAngles.z = 0.85
            arm.eulerAngles.y = zSign * 0.2
            torso.addChildNode(arm)
            let forearm = GeometryKit3D.softCapsule(radius: 0.028, height: 0.2, material: skin)
            forearm.name = "skinPart"
            forearm.position = SCNVector3(0.02, -0.18, 0)
            forearm.eulerAngles.z = 0.45
            arm.addChildNode(forearm)
        }
        torso.position = SCNVector3(0, 0.02, 0)
        hip.addChildNode(torso)

        head.geometry = SCNSphere(radius: 0.095)
        head.geometry?.firstMaterial = skin
        head.scale = SCNVector3(0.92, 1.06, 0.88)
        head.position = SCNVector3(0.06, 0.44, 0)
        torso.addChildNode(head)

        hairRoot = SCNNode()
        head.addChildNode(hairRoot)
        rebuildHair()

        position = SCNVector3(0, 0.02, 0)
        eulerAngles.x = 0.02
        addChildNode(hip)
    }

    private func rebuildHair() {
        hairRoot.childNodes.forEach { $0.removeFromParentNode() }
        let hairMat = Materials3D.satin(RanchPalette.hair(look.hairColor), roughness: 0.62)
        if look.gender == .female {
            for i in 0..<10 {
                let lock = GeometryKit3D.softCapsule(radius: 0.02, height: 0.28, material: hairMat)
                lock.position = SCNVector3(-0.04 - Float(i) * 0.01, -0.08 - Float(i) * 0.02, -0.09)
                lock.eulerAngles.z = 0.9
                hairRoot.addChildNode(lock)
            }
        }
    }
}
