import SceneKit
import UIKit

/// Soft HT leadhook accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLeadHookLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addRings(on: root)
        addCoils(on: root)
        addClips(on: root)
        addBar(on: root)
        addBase(on: root)
        addHalters(on: root)
        addTags(on: root)
        addBucket(on: root)
        addMat(on: root)
        addLantern(on: root)
        addShadow(on: root)
        polishLeadHookMaterials(on: root)
    

    }
    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htLeadPost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadPost"
        let p = WorldCoords3D.place(.pasture)
        let p0 = GeometryKit3D.leadHookPost()
        p0.position = SCNVector3(p.x + 1.0, 0, p.z - 3.5)
        group.addChildNode(p0)
        root.addChildNode(group)
    

    }
    private static func addRings(on root: SCNNode) {
        if root.childNode(withName: "htLeadRings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadRings"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let r = GeometryKit3D.leadHookRing(index: i)
            r.position = SCNVector3(p.x + 1.0 + Float(i) * 0.35 - 0.5, 1.2, p.z - 3.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addCoils(on root: SCNNode) {
        if root.childNode(withName: "htLeadCoils", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadCoils"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let c = GeometryKit3D.leadRopeCoil(index: i)
            c.position = SCNVector3(p.x + 0.6 + Float(i) * 0.4, 1.15, p.z - 3.45)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addClips(on root: SCNNode) {
        if root.childNode(withName: "htLeadClips", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadClips"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let c = GeometryKit3D.leadHookClip(index: i)
            c.position = SCNVector3(p.x + 0.6 + Float(i) * 0.4, 1.05, p.z - 3.45)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addBar(on root: SCNNode) {
        if root.childNode(withName: "htLeadBar", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadBar"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.leadHookCrossbar()
        b.position = SCNVector3(p.x + 1.0, 0, p.z - 3.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htLeadBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.leadHookBase()
        b.position = SCNVector3(p.x + 1.0, 0, p.z - 3.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addHalters(on root: SCNNode) {
        if root.childNode(withName: "htLeadHalters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadHalters"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let h = GeometryKit3D.leadHookHalter(index: i)
            h.position = SCNVector3(p.x + 0.5 + Float(i) * 0.9, 0.9, p.z - 3.4)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addTags(on root: SCNNode) {
        if root.childNode(withName: "htLeadTags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadTags"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let t = GeometryKit3D.leadHookNameTag(index: i)
            t.position = SCNVector3(p.x + 0.6 + Float(i) * 0.4, 1.35, p.z - 3.45)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htLeadBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadBucket"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.leadHookBucket()
        b.position = SCNVector3(p.x + 1.6, 0, p.z - 3.2)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htLeadMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadMat"
        let p = WorldCoords3D.place(.pasture)
        let m = GeometryKit3D.leadHookMat()
        m.position = SCNVector3(p.x + 1.0, 0, p.z - 3.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htLeadLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadLantern"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.leadHookLantern()
        l.position = SCNVector3(p.x + 1.0, 1.45, p.z - 3.5)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htLeadShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeadShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.leadHookShadow()
        s.position = SCNVector3(p.x + 1.0, 0.01, p.z - 3.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishLeadHookMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htLeadPost",
            "htLeadRings",
            "htLeadCoils",
            "htLeadClips",
            "htLeadBar",
            "htLeadBase",
            "htLeadHalters",
            "htLeadTags",
            "htLeadBucket",
            "htLeadMat",
            "htLeadLantern",
            "htLeadShadow",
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
