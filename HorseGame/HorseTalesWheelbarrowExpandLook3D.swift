import SceneKit
import UIKit

/// Soft HT wheelbarrowexpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWheelbarrowExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addBasin(on: root)
        addTire(on: root)
        addHandles(on: root)
        addHay(on: root)
        addDirt(on: root)
        addStand(on: root)
        addRake(on: root)
        addBucket(on: root)
        addMud(on: root)
        addGloves(on: root)
        addSign(on: root)
        addShadow(on: root)
        polishWheelbarrowExpandMaterials(on: root)
    

    }
    private static func addBasin(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpBasin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpBasin"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wheelExpandBasin()
        b.position = SCNVector3(p.x - 1.5, 0, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addTire(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpTire", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpTire"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.wheelExpandTire()
        t.position = SCNVector3(p.x - 0.9, 0.25, p.z - 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addHandles(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpHandles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpHandles"
        let p = WorldCoords3D.place(.frankGarden)
        let h = GeometryKit3D.wheelExpandHandles()
        h.position = SCNVector3(p.x - 1.5, 0, p.z - 1.5)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpHay"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let h = GeometryKit3D.wheelExpandLoadHay(index: i)
            h.position = SCNVector3(p.x - 1.7 + Float(i) * 0.2, 0.65, p.z - 1.5)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addDirt(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpDirt", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpDirt"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let d = GeometryKit3D.wheelExpandLoadDirt(index: i)
            d.position = SCNVector3(p.x - 1.5 + Float(i) * 0.2, 0.7, p.z - 1.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    

    }
    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpStand"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.wheelExpandStand()
        s.position = SCNVector3(p.x - 1.5, 0, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addRake(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpRake", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpRake"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.wheelExpandToolRake()
        r.position = SCNVector3(p.x - 2.2, 0, p.z - 1.2)
        r.eulerAngles.z = 0.25
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpBucket"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wheelExpandBucket()
        b.position = SCNVector3(p.x - 2.0, 0, p.z - 1.8)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addMud(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpMud", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpMud"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let m = GeometryKit3D.wheelExpandMud(index: i)
            m.position = SCNVector3(p.x - 0.6 + Float(i) * 0.2, 0.01, p.z - 1.5)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    

    }
    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpGloves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let g = GeometryKit3D.wheelExpandGlove(index: i)
            g.position = SCNVector3(p.x - 2.1 + Float(i) * 0.15, 0.02, p.z - 1.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpSign"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.wheelExpandSign()
        s.position = SCNVector3(p.x - 2.4, 0, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWheelExpShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelExpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.wheelExpandShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishWheelbarrowExpandMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htWheelExpBasin",
            "htWheelExpTire",
            "htWheelExpHandles",
            "htWheelExpHay",
            "htWheelExpDirt",
            "htWheelExpStand",
            "htWheelExpRake",
            "htWheelExpBucket",
            "htWheelExpMud",
            "htWheelExpGloves",
            "htWheelExpSign",
            "htWheelExpShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
