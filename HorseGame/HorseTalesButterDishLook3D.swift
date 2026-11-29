import SceneKit
import UIKit

/// Soft HT ButterDish accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButterDishLook3D {

    static func applyAll(on root: SCNNode) {
        addButterBody(on: root)
        addButterLid(on: root)
        addButterStick(on: root)
        addButterKnife(on: root)
        addButterCurls(on: root)
        addButterPlate(on: root)
        addButterCloth(on: root)
        addButterSalt(on: root)
        addButterPepper(on: root)
        addButterCrumbs(on: root)
        addButterBase(on: root)
        addButterShadow(on: root)
        polishButterDishMaterials(on: root)
    }

    private static func addButterBody(on root: SCNNode) {
        if root.childNode(withName: "htButterBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.butterDishBody()
        b.position = SCNVector3(p.x + 1.8, 0.1, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addButterLid(on root: SCNNode) {
        if root.childNode(withName: "htButterLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterLid"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.butterDishLid()
        l.position = SCNVector3(p.x + 2.05, 0.12, p.z - 0.2)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addButterStick(on root: SCNNode) {
        if root.childNode(withName: "htButterStick", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterStick"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.butterDishStick()
        s.position = SCNVector3(p.x + 1.8, 0.14, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addButterKnife(on root: SCNNode) {
        if root.childNode(withName: "htButterKnife", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterKnife"
        let p = WorldCoords3D.place(.house)
        let k = GeometryKit3D.butterDishKnife()
        k.position = SCNVector3(p.x + 1.6, 0.12, p.z - 0.15)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addButterCurls(on root: SCNNode) {
        if root.childNode(withName: "htButterCurls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterCurls"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let c = GeometryKit3D.butterDishCurl(index: i)
            c.position = SCNVector3(p.x + 1.95 + Float(i) * 0.06, 0.1, p.z - 0.4)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addButterPlate(on root: SCNNode) {
        if root.childNode(withName: "htButterPlate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterPlate"
        let p = WorldCoords3D.place(.house)
        let p2 = GeometryKit3D.butterDishPlate()
        p2.position = SCNVector3(p.x + 1.8, 0.06, p.z - 0.3)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addButterCloth(on root: SCNNode) {
        if root.childNode(withName: "htButterCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.butterDishCloth()
        c.position = SCNVector3(p.x + 1.8, 0.04, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addButterSalt(on root: SCNNode) {
        if root.childNode(withName: "htButterSalt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterSalt"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.butterDishSalt()
        s.position = SCNVector3(p.x + 1.55, 0.1, p.z - 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addButterPepper(on root: SCNNode) {
        if root.childNode(withName: "htButterPepper", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterPepper"
        let p = WorldCoords3D.place(.house)
        let pe = GeometryKit3D.butterDishPepper()
        pe.position = SCNVector3(p.x + 1.55, 0.1, p.z - 0.25)
        group.addChildNode(pe)
        root.addChildNode(group)
    }

    private static func addButterCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htButterCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.butterDishCrumb(index: i)
            c.position = SCNVector3(p.x + 1.7 + Float(i) * 0.05, 0.07, p.z - 0.15)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addButterBase(on root: SCNNode) {
        if root.childNode(withName: "htButterBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.butterDishBase()
        b.position = SCNVector3(p.x + 1.8, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addButterShadow(on root: SCNNode) {
        if root.childNode(withName: "htButterShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.butterDishShadow()
        sh.position = SCNVector3(p.x + 1.8, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishButterDishMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
