import SceneKit
import UIKit

/// Soft HT BreadLoaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBreadLoafLook3D {

    static func applyAll(on root: SCNNode) {
        addBreadBody(on: root)
        addBreadSlices(on: root)
        addBreadBoard(on: root)
        addBreadKnife(on: root)
        addBreadButter(on: root)
        addBreadCrumbs(on: root)
        addBreadBasket(on: root)
        addBreadCloth(on: root)
        addBreadRolls(on: root)
        addBreadMitt(on: root)
        addBreadBase(on: root)
        addBreadShadow(on: root)
        polishBreadLoafMaterials(on: root)
    }

    private static func addBreadBody(on root: SCNNode) {
        if root.childNode(withName: "htBreadBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.breadLoafBody()
        b.position = SCNVector3(p.x - 0.5, 0.2, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBreadSlices(on root: SCNNode) {
        if root.childNode(withName: "htBreadSlices", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadSlices"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.breadLoafSlice(index: i)
            s.position = SCNVector3(p.x - 0.2 + Float(i) * 0.1, 0.18, p.z + 0.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBreadBoard(on root: SCNNode) {
        if root.childNode(withName: "htBreadBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadBoard"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.breadLoafBoard()
        b.position = SCNVector3(p.x - 0.5, 0.08, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBreadKnife(on root: SCNNode) {
        if root.childNode(withName: "htBreadKnife", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadKnife"
        let p = WorldCoords3D.place(.house)
        let k = GeometryKit3D.breadLoafKnife()
        k.position = SCNVector3(p.x - 0.7, 0.15, p.z + 0.95)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addBreadButter(on root: SCNNode) {
        if root.childNode(withName: "htBreadButter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadButter"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.breadLoafButter()
        b.position = SCNVector3(p.x - 0.35, 0.15, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBreadCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htBreadCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let c = GeometryKit3D.breadLoafCrumbs(index: i)
            c.position = SCNVector3(p.x - 0.6 + Float(i) * 0.08, 0.1, p.z + 0.7)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addBreadBasket(on root: SCNNode) {
        if root.childNode(withName: "htBreadBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadBasket"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.breadLoafBasket()
        b.position = SCNVector3(p.x - 0.9, 0.12, p.z + 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBreadCloth(on root: SCNNode) {
        if root.childNode(withName: "htBreadCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.breadLoafCloth()
        c.position = SCNVector3(p.x - 0.5, 0.12, p.z + 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addBreadRolls(on root: SCNNode) {
        if root.childNode(withName: "htBreadRolls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadRolls"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let r = GeometryKit3D.breadLoafRoll(index: i)
            r.position = SCNVector3(p.x - 0.9 + Float(i) * 0.1, 0.25, p.z + 0.7)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addBreadMitt(on root: SCNNode) {
        if root.childNode(withName: "htBreadMitt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadMitt"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.breadLoafOvenMitt()
        m.position = SCNVector3(p.x - 0.2, 0.1, p.z + 0.65)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addBreadBase(on root: SCNNode) {
        if root.childNode(withName: "htBreadBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.breadLoafBase()
        b.position = SCNVector3(p.x - 0.5, 0.01, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBreadShadow(on root: SCNNode) {
        if root.childNode(withName: "htBreadShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBreadShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.breadLoafShadow()
        sh.position = SCNVector3(p.x - 0.5, 0.005, p.z + 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBreadLoafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
