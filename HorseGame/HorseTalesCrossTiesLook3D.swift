import SceneKit
import UIKit

/// Soft HT crossties accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCrossTiesLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addRopes(on: root)
        addRings(on: root)
        addSnaps(on: root)
        addMat(on: root)
        addBuckets(on: root)
        addGroom(on: root)
        addHooks(on: root)
        addLeads(on: root)
        addLantern(on: root)
        addPath(on: root)
        addShadow(on: root)
        polishCrossTiesMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htCrossPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossPosts"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let p0 = GeometryKit3D.crossTiePost(index: i)
            p0.position = SCNVector3(p.x + (i == 0 ? -1.2 : 1.2), 0, p.z - 0.5)
            group.addChildNode(p0)
        }
        root.addChildNode(group)
    

    }
    private static func addRopes(on root: SCNNode) {
        if root.childNode(withName: "htCrossRopes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossRopes"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let r = GeometryKit3D.crossTieRope(index: i)
            r.position = SCNVector3(p.x + (i == 0 ? -0.6 : 0.6), 0, p.z - 0.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addRings(on root: SCNNode) {
        if root.childNode(withName: "htCrossRings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossRings"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<4 {
            let r = GeometryKit3D.crossTieRing(index: i)
            r.position = SCNVector3(p.x - 1.2 + Float(i) * 0.8, 1.4, p.z - 0.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addSnaps(on root: SCNNode) {
        if root.childNode(withName: "htCrossSnaps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossSnaps"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let s = GeometryKit3D.crossTiePanicSnap(index: i)
            s.position = SCNVector3(p.x + (i == 0 ? -0.3 : 0.3), 1.4, p.z - 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htCrossMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossMat"
        let p = WorldCoords3D.place(.washRack)
        let m = GeometryKit3D.crossTieMat()
        m.position = SCNVector3(p.x, 0, p.z - 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addBuckets(on root: SCNNode) {
        if root.childNode(withName: "htCrossBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossBuckets"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let b = GeometryKit3D.crossTieBucket(index: i)
            b.position = SCNVector3(p.x - 1.5 + Float(i) * 3.0, 0, p.z - 0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addGroom(on root: SCNNode) {
        if root.childNode(withName: "htCrossGroom", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossGroom"
        let p = WorldCoords3D.place(.washRack)
        let g = GeometryKit3D.crossTieGroomBox()
        g.position = SCNVector3(p.x + 1.5, 0, p.z - 0.9)
        group.addChildNode(g)
        root.addChildNode(group)
    

    }
    private static func addHooks(on root: SCNNode) {
        if root.childNode(withName: "htCrossHooks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossHooks"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let h = GeometryKit3D.crossTieHook(index: i)
            h.position = SCNVector3(p.x - 1.2, 0.8 + Float(i) * 0.3, p.z - 0.4)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addLeads(on root: SCNNode) {
        if root.childNode(withName: "htCrossLeads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossLeads"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let l = GeometryKit3D.crossTieLead(index: i)
            l.position = SCNVector3(p.x - 1.2, 1.0 + Float(i) * 0.3, p.z - 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htCrossLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossLantern"
        let p = WorldCoords3D.place(.washRack)
        let l = GeometryKit3D.crossTieLantern()
        l.position = SCNVector3(p.x + 1.2, 1.8, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htCrossPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossPath"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let s = GeometryKit3D.crossTiePathStone(index: i)
            s.position = SCNVector3(p.x, 0, p.z + 0.3 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrossShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossShadow"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.crossTieShadow()
        s.position = SCNVector3(p.x, 0.01, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishCrossTiesMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htCrossPosts",
            "htCrossRopes",
            "htCrossRings",
            "htCrossSnaps",
            "htCrossMat",
            "htCrossBuckets",
            "htCrossGroom",
            "htCrossHooks",
            "htCrossLeads",
            "htCrossLantern",
            "htCrossPath",
            "htCrossShadow",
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
