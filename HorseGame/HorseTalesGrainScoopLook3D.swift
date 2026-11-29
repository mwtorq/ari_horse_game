import SceneKit
import UIKit

/// Soft HT grainscoop accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGrainScoopLook3D {

    static func applyAll(on root: SCNNode) {
        addScoop(on: root)
        addHandle(on: root)
        addPiles(on: root)
        addCan(on: root)
        addFunnel(on: root)
        addSacks(on: root)
        addSpill(on: root)
        addRack(on: root)
        addTag(on: root)
        addLid(on: root)
        addGuard(on: root)
        addShadow(on: root)
        polishGrainScoopMaterials(on: root)
    

    }
    private static func addScoop(on root: SCNNode) {
        if root.childNode(withName: "htGrainScoop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainScoop"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.grainScoopBody()
        s.position = SCNVector3(p.x + 2.2, 0.9, p.z - 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htGrainHandle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.grainScoopHandle()
        h.position = SCNVector3(p.x + 2.2, 0.95, p.z - 0.8)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addPiles(on root: SCNNode) {
        if root.childNode(withName: "htGrainPiles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainPiles"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let p0 = GeometryKit3D.grainPile(index: i)
            p0.position = SCNVector3(p.x + 2.0 + Float(i) * 0.25, 0, p.z - 0.5)
            group.addChildNode(p0)
        }
        root.addChildNode(group)
    

    }
    private static func addCan(on root: SCNNode) {
        if root.childNode(withName: "htGrainCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainCan"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.grainMeasureCan()
        c.position = SCNVector3(p.x + 2.6, 0, p.z - 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addFunnel(on root: SCNNode) {
        if root.childNode(withName: "htGrainFunnel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainFunnel"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.grainFunnel()
        f.position = SCNVector3(p.x + 2.8, 0, p.z - 0.9)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addSacks(on root: SCNNode) {
        if root.childNode(withName: "htGrainSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.grainSackOpen(index: i)
            s.position = SCNVector3(p.x + 1.7, 0, p.z - 0.9 - Float(i) * 0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addSpill(on root: SCNNode) {
        if root.childNode(withName: "htGrainSpill", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainSpill"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let s = GeometryKit3D.grainSpillTrail(index: i)
            s.position = SCNVector3(p.x + 2.3 + Float(i) * 0.15, 0.01, p.z - 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htGrainRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainRack"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.grainScoopRack()
        r.position = SCNVector3(p.x + 2.2, 0.85, p.z - 0.8)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addTag(on root: SCNNode) {
        if root.childNode(withName: "htGrainTag", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainTag"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.grainLabelTag()
        t.position = SCNVector3(p.x + 1.7, 0.4, p.z - 0.75)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htGrainLid", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainLid"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.grainLidCover()
        l.position = SCNVector3(p.x + 2.5, 0.55, p.z - 1.1)
        l.eulerAngles.x = -0.4
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addGuard(on root: SCNNode) {
        if root.childNode(withName: "htGrainGuard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainGuard"
        let p = WorldCoords3D.place(.barn)
        let g = GeometryKit3D.grainMouseGuard()
        g.position = SCNVector3(p.x + 1.9, 0.3, p.z - 1.15)
        group.addChildNode(g)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrainShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.grainScoopShadow()
        s.position = SCNVector3(p.x + 2.2, 0.01, p.z - 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishGrainScoopMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htGrainScoop",
            "htGrainHandle",
            "htGrainPiles",
            "htGrainCan",
            "htGrainFunnel",
            "htGrainSacks",
            "htGrainSpill",
            "htGrainRack",
            "htGrainTag",
            "htGrainLid",
            "htGrainGuard",
            "htGrainShadow",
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
