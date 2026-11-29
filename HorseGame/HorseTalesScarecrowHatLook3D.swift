import SceneKit
import UIKit

/// Soft HT ScarecrowHat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesScarecrowHatLook3D {

    static func applyAll(on root: SCNNode) {
        addScareHatCrown(on: root)
        addScareHatBrim(on: root)
        addScareHatBand(on: root)
        addScareHatFeather(on: root)
        addScareHatStand(on: root)
        addScareHatPeg(on: root)
        addScareHatPatch(on: root)
        addScareHatFlower(on: root)
        addScareHatHook(on: root)
        addScareHatSign(on: root)
        addScareHatBase(on: root)
        addScareHatShadow(on: root)
        polishScarecrowHatMaterials(on: root)
    }

    private static func addScareHatCrown(on root: SCNNode) {
        if root.childNode(withName: "htScareHatCrown", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatCrown"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.scarecrowHatCrown()
        c.position = SCNVector3(p.x + 2.0, 1.5, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addScareHatBrim(on root: SCNNode) {
        if root.childNode(withName: "htScareHatBrim", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatBrim"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.scarecrowHatBrim()
        b.position = SCNVector3(p.x + 2.0, 1.4, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addScareHatBand(on root: SCNNode) {
        if root.childNode(withName: "htScareHatBand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatBand"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.scarecrowHatBand()
        b.position = SCNVector3(p.x + 2.0, 1.45, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addScareHatFeather(on root: SCNNode) {
        if root.childNode(withName: "htScareHatFeather", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatFeather"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.scarecrowHatFeather()
        f.position = SCNVector3(p.x + 2.15, 1.6, p.z - 0.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addScareHatStand(on root: SCNNode) {
        if root.childNode(withName: "htScareHatStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatStand"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.scarecrowHatStand()
        s.position = SCNVector3(p.x + 2.0, 0.6, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addScareHatPeg(on root: SCNNode) {
        if root.childNode(withName: "htScareHatPeg", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatPeg"
        let p = WorldCoords3D.place(.gardenPlots)
        let p2 = GeometryKit3D.scarecrowHatPeg()
        p2.position = SCNVector3(p.x + 2.0, 1.35, p.z - 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addScareHatPatch(on root: SCNNode) {
        if root.childNode(withName: "htScareHatPatch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatPatch"
        let p = WorldCoords3D.place(.gardenPlots)
        let p2 = GeometryKit3D.scarecrowHatPatch()
        p2.position = SCNVector3(p.x + 2.08, 1.55, p.z - 0.4)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addScareHatFlower(on root: SCNNode) {
        if root.childNode(withName: "htScareHatFlower", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatFlower"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.scarecrowHatFlower()
        f.position = SCNVector3(p.x + 1.85, 1.5, p.z - 0.4)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addScareHatHook(on root: SCNNode) {
        if root.childNode(withName: "htScareHatHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatHook"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.scarecrowHatHook()
        h.position = SCNVector3(p.x + 2.0, 1.35, p.z - 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addScareHatSign(on root: SCNNode) {
        if root.childNode(withName: "htScareHatSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatSign"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.scarecrowHatSign()
        s.position = SCNVector3(p.x + 2.0, 0.9, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addScareHatBase(on root: SCNNode) {
        if root.childNode(withName: "htScareHatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.scarecrowHatBase()
        b.position = SCNVector3(p.x + 2.0, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addScareHatShadow(on root: SCNNode) {
        if root.childNode(withName: "htScareHatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHatShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.scarecrowHatShadow()
        sh.position = SCNVector3(p.x + 2.0, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishScarecrowHatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
