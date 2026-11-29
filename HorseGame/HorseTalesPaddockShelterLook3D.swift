import SceneKit
import UIKit

/// Soft HT paddockshelter accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPaddockShelterLook3D {

    static func applyAll(on root: SCNNode) {
        addRoof(on: root)
        addPosts(on: root)
        addBack(on: root)
        addHay(on: root)
        addTrough(on: root)
        addBuckets(on: root)
        addSalt(on: root)
        addFence(on: root)
        addLantern(on: root)
        addPath(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishPaddockShelterMaterials(on: root)
    

    }
    private static func addRoof(on root: SCNNode) {
        if root.childNode(withName: "htPaddockRoof", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockRoof"
        let p = WorldCoords3D.place(.pasture)
        let r = GeometryKit3D.paddockShelterRoof()
        r.position = SCNVector3(p.x + 6.0, 0, p.z + 4.0)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htPaddockPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockPosts"
        let p = WorldCoords3D.place(.pasture)
        let posts = GeometryKit3D.paddockShelterPosts()
        posts.position = SCNVector3(p.x + 6.0, 0, p.z + 4.0)
        group.addChildNode(posts)
        root.addChildNode(group)
    

    }
    private static func addBack(on root: SCNNode) {
        if root.childNode(withName: "htPaddockBack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockBack"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.paddockShelterBack()
        b.position = SCNVector3(p.x + 6.0, 0, p.z + 4.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htPaddockHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockHay"
        let p = WorldCoords3D.place(.pasture)
        let h = GeometryKit3D.paddockShelterHay()
        h.position = SCNVector3(p.x + 5.0, 0, p.z + 3.5)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addTrough(on root: SCNNode) {
        if root.childNode(withName: "htPaddockTrough", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockTrough"
        let p = WorldCoords3D.place(.pasture)
        let t = GeometryKit3D.paddockShelterTrough()
        t.position = SCNVector3(p.x + 7.0, 0, p.z + 3.5)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addBuckets(on root: SCNNode) {
        if root.childNode(withName: "htPaddockBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockBuckets"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.paddockShelterBucket(index: i)
            b.position = SCNVector3(p.x + 7.5 + Float(i) * 0.4, 0, p.z + 4.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addSalt(on root: SCNNode) {
        if root.childNode(withName: "htPaddockSalt", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockSalt"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.paddockShelterSalt()
        s.position = SCNVector3(p.x + 5.2, 0, p.z + 4.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htPaddockFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockFence"
        let p = WorldCoords3D.place(.pasture)
        let f = GeometryKit3D.paddockShelterFence()
        f.position = SCNVector3(p.x + 6.0, 0, p.z + 5.5)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htPaddockLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockLantern"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.paddockShelterLantern()
        l.position = SCNVector3(p.x + 6.0, 1.8, p.z + 3.0)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htPaddockPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockPath"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let s = GeometryKit3D.paddockShelterPath(index: i)
            s.position = SCNVector3(p.x + 6.0, 0, p.z + 5.8 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htPaddockMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockMat"
        let p = WorldCoords3D.place(.pasture)
        let m = GeometryKit3D.paddockShelterMat()
        m.position = SCNVector3(p.x + 6.0, 0, p.z + 4.0)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaddockShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.paddockShelterShadow()
        s.position = SCNVector3(p.x + 6.0, 0.01, p.z + 4.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishPaddockShelterMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htPaddockRoof",
            "htPaddockPosts",
            "htPaddockBack",
            "htPaddockHay",
            "htPaddockTrough",
            "htPaddockBuckets",
            "htPaddockSalt",
            "htPaddockFence",
            "htPaddockLantern",
            "htPaddockPath",
            "htPaddockMat",
            "htPaddockShadow",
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
