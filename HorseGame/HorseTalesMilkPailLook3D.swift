import SceneKit
import UIKit

/// Soft HT MilkPail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMilkPailLook3D {

    static func applyAll(on root: SCNNode) {
        addMilkBody(on: root)
        addMilkHandle(on: root)
        addMilkLid(on: root)
        addMilkLiquid(on: root)
        addMilkStool(on: root)
        addMilkCans(on: root)
        addMilkCloth(on: root)
        addMilkButter(on: root)
        addMilkChurn(on: root)
        addMilkSign(on: root)
        addMilkBase(on: root)
        addMilkShadow(on: root)
        polishMilkPailMaterials(on: root)
    }

    private static func addMilkBody(on root: SCNNode) {
        if root.childNode(withName: "htMilkBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkBody"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.milkPailBody()
        b.position = SCNVector3(p.x - 1.0, 0.25, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMilkHandle(on root: SCNNode) {
        if root.childNode(withName: "htMilkHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.milkPailHandle()
        h.position = SCNVector3(p.x - 1.0, 0.5, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addMilkLid(on root: SCNNode) {
        if root.childNode(withName: "htMilkLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkLid"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.milkPailLid()
        l.position = SCNVector3(p.x - 0.6, 0.35, p.z + 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addMilkLiquid(on root: SCNNode) {
        if root.childNode(withName: "htMilkLiquid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkLiquid"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.milkPailMilk()
        m.position = SCNVector3(p.x - 1.0, 0.35, p.z + 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addMilkStool(on root: SCNNode) {
        if root.childNode(withName: "htMilkStool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkStool"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.milkPailStool()
        s.position = SCNVector3(p.x - 1.4, 0, p.z + 0.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addMilkCans(on root: SCNNode) {
        if root.childNode(withName: "htMilkCans", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkCans"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let c = GeometryKit3D.milkPailCan(index: i)
            c.position = SCNVector3(p.x - 0.5 + Float(i) * 0.3, 0.22, p.z + 0.3)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addMilkCloth(on root: SCNNode) {
        if root.childNode(withName: "htMilkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.milkPailCloth()
        c.position = SCNVector3(p.x - 1.2, 0.08, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMilkButter(on root: SCNNode) {
        if root.childNode(withName: "htMilkButter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkButter"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.milkPailButter()
        b.position = SCNVector3(p.x - 0.8, 0.1, p.z + 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMilkChurn(on root: SCNNode) {
        if root.childNode(withName: "htMilkChurn", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkChurn"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.milkPailChurn()
        c.position = SCNVector3(p.x - 1.5, 0.25, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMilkSign(on root: SCNNode) {
        if root.childNode(withName: "htMilkSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkSign"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.milkPailSign()
        s.position = SCNVector3(p.x - 1.0, 0.7, p.z + 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addMilkBase(on root: SCNNode) {
        if root.childNode(withName: "htMilkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.milkPailBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMilkShadow(on root: SCNNode) {
        if root.childNode(withName: "htMilkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.milkPailShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMilkPailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
