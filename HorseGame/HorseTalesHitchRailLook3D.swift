import SceneKit
import UIKit

/// Soft HT hitchrail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHitchRailLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addBar(on: root)
        addRings(on: root)
        addLeads(on: root)
        addBase(on: root)
        addBuckets(on: root)
        addFork(on: root)
        addMat(on: root)
        addBrace(on: root)
        addLantern(on: root)
        addPath(on: root)
        addShadow(on: root)
        polishHitchRailMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htHitchPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchPosts"
        let p = WorldCoords3D.place(.pasture)
        let posts = GeometryKit3D.hitchRailPosts()
        posts.position = SCNVector3(p.x - 2.0, 0, p.z + 3.0)
        group.addChildNode(posts)
        root.addChildNode(group)
    

    }
    private static func addBar(on root: SCNNode) {
        if root.childNode(withName: "htHitchBar", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchBar"
        let p = WorldCoords3D.place(.pasture)
        let bar = GeometryKit3D.hitchRailBar()
        bar.position = SCNVector3(p.x - 2.0, 0, p.z + 3.0)
        group.addChildNode(bar)
        root.addChildNode(group)
    

    }
    private static func addRings(on root: SCNNode) {
        if root.childNode(withName: "htHitchRings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchRings"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let r = GeometryKit3D.hitchRing(index: i)
            r.position = SCNVector3(p.x - 2.0 + Float(i) * 0.7 - 1.05, 1.05, p.z + 2.95)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addLeads(on root: SCNNode) {
        if root.childNode(withName: "htHitchLeads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchLeads"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let l = GeometryKit3D.hitchLeadCoil(index: i)
            l.position = SCNVector3(p.x - 2.5 + Float(i) * 1.2, 1.0, p.z + 2.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    

    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHitchBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.hitchRailBase()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addBuckets(on root: SCNNode) {
        if root.childNode(withName: "htHitchBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchBuckets"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.hitchBucket(index: i)
            b.position = SCNVector3(p.x - 3.0 + Float(i) * 2.2, 0, p.z + 3.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addFork(on root: SCNNode) {
        if root.childNode(withName: "htHitchFork", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchFork"
        let p = WorldCoords3D.place(.pasture)
        let f = GeometryKit3D.hitchManureFork()
        f.position = SCNVector3(p.x - 0.6, 0, p.z + 3.3)
        f.eulerAngles.z = 0.2
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htHitchMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchMat"
        let p = WorldCoords3D.place(.pasture)
        let m = GeometryKit3D.hitchMat()
        m.position = SCNVector3(p.x - 2.0, 0, p.z + 3.0)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addBrace(on root: SCNNode) {
        if root.childNode(withName: "htHitchBrace", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchBrace"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.hitchCrossBrace()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htHitchLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchLantern"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.hitchLantern()
        l.position = SCNVector3(p.x - 0.8, 1.2, p.z + 3.0)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHitchPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchPath"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let s = GeometryKit3D.hitchPathStone(index: i)
            s.position = SCNVector3(p.x - 2.0, 0, p.z + 3.7 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHitchShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHitchShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.hitchRailShadow()
        s.position = SCNVector3(p.x - 2.0, 0.01, p.z + 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishHitchRailMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htHitchPosts",
            "htHitchBar",
            "htHitchRings",
            "htHitchLeads",
            "htHitchBase",
            "htHitchBuckets",
            "htHitchFork",
            "htHitchMat",
            "htHitchBrace",
            "htHitchLantern",
            "htHitchPath",
            "htHitchShadow",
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
