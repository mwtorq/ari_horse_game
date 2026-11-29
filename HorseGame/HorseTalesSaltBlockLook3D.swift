import SceneKit
import UIKit

/// Soft HT saltblock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSaltBlockLook3D {

    static func applyAll(on root: SCNNode) {
        addCubes(on: root)
        addHolder(on: root)
        addWear(on: root)
        addMinerals(on: root)
        addPost(on: root)
        addChain(on: root)
        addStand(on: root)
        addCrumbs(on: root)
        addWater(on: root)
        addRail(on: root)
        addSign(on: root)
        addShadow(on: root)
        polishSaltBlockMaterials(on: root)
    

    }
    private static func addCubes(on root: SCNNode) {
        if root.childNode(withName: "htSaltCubes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltCubes"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let c = GeometryKit3D.saltBlockCube(index: i)
            c.position = SCNVector3(p.x - 3.0 + Float(i) * 0.5, 0, p.z - 2.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addHolder(on root: SCNNode) {
        if root.childNode(withName: "htSaltHolder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltHolder"
        let p = WorldCoords3D.place(.pasture)
        let h = GeometryKit3D.saltBlockHolder()
        h.position = SCNVector3(p.x - 3.0, 0, p.z - 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addWear(on root: SCNNode) {
        if root.childNode(withName: "htSaltWear", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltWear"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let w = GeometryKit3D.saltLickWear(index: i)
            w.position = SCNVector3(p.x - 2.9 + Float(i) * 0.15, 0.3, p.z - 1.9)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    

    }
    private static func addMinerals(on root: SCNNode) {
        if root.childNode(withName: "htSaltMinerals", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltMinerals"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let m = GeometryKit3D.saltMineralBag(index: i)
            m.position = SCNVector3(p.x - 3.8, 0, p.z - 2.0 - Float(i) * 0.3)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    

    }
    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htSaltPost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltPost"
        let p = WorldCoords3D.place(.pasture)
        let p0 = GeometryKit3D.saltBlockPost()
        p0.position = SCNVector3(p.x - 2.2, 0, p.z - 2.0)
        group.addChildNode(p0)
        root.addChildNode(group)
    

    }
    private static func addChain(on root: SCNNode) {
        if root.childNode(withName: "htSaltChain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltChain"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.saltBlockChain()
        c.position = SCNVector3(p.x - 2.2, 0.85, p.z - 2.0)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htSaltStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltStand"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.saltBlockStand()
        s.position = SCNVector3(p.x - 2.5, 0, p.z - 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htSaltCrumbs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltCrumbs"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let c = GeometryKit3D.saltCrumbTrail(index: i)
            c.position = SCNVector3(p.x - 2.8 + Float(i) * 0.2, 0.01, p.z - 1.7)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addWater(on root: SCNNode) {
        if root.childNode(withName: "htSaltWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltWater"
        let p = WorldCoords3D.place(.pasture)
        let w = GeometryKit3D.saltWaterBucket()
        w.position = SCNVector3(p.x - 3.5, 0, p.z - 1.5)
        group.addChildNode(w)
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htSaltRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltRail"
        let p = WorldCoords3D.place(.pasture)
        let r = GeometryKit3D.saltFenceRail()
        r.position = SCNVector3(p.x - 3.0, 0, p.z - 2.6)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htSaltSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltSign"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.saltBlockSign()
        s.position = SCNVector3(p.x - 4.0, 0, p.z - 2.2)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSaltShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.saltBlockShadow()
        s.position = SCNVector3(p.x - 3.0, 0.01, p.z - 2.0)
        s.scale = SCNVector3(1.8, 1, 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishSaltBlockMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htSaltCubes",
            "htSaltHolder",
            "htSaltWear",
            "htSaltMinerals",
            "htSaltPost",
            "htSaltChain",
            "htSaltStand",
            "htSaltCrumbs",
            "htSaltWater",
            "htSaltRail",
            "htSaltSign",
            "htSaltShadow",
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
