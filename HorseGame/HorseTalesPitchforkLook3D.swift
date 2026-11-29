import SceneKit
import UIKit

/// Soft HT pitchfork accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPitchforkLook3D {

    static func applyAll(on root: SCNNode) {
        addHandle(on: root)
        addTines(on: root)
        addLean(on: root)
        addHay(on: root)
        addRack(on: root)
        addShovel(on: root)
        addRake(on: root)
        addGloves(on: root)
        addManure(on: root)
        addBucket(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishPitchforkMaterials(on: root)
    

    }
    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htPitchHandle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.pitchforkHandle()
        h.position = SCNVector3(p.x - 3.5, 0, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addTines(on root: SCNNode) {
        if root.childNode(withName: "htPitchTines", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchTines"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.pitchforkTines()
        t.position = SCNVector3(p.x - 3.5, 1.4, p.z + 0.5)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addLean(on root: SCNNode) {
        if root.childNode(withName: "htPitchLean", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchLean"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.pitchforkLean()
        l.position = SCNVector3(p.x - 3.2, 0, p.z + 0.7)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htPitchHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchHay"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.pitchforkHayClump(index: i)
            h.position = SCNVector3(p.x - 3.7 + Float(i) * 0.2, 0.02, p.z + 0.8)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htPitchRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchRack"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.pitchforkRack()
        r.position = SCNVector3(p.x - 3.5, 0, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addShovel(on root: SCNNode) {
        if root.childNode(withName: "htPitchShovel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchShovel"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.pitchforkShovel()
        s.position = SCNVector3(p.x - 3.0, 0, p.z + 0.4)
        s.eulerAngles.z = 0.2
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addRake(on root: SCNNode) {
        if root.childNode(withName: "htPitchRake", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchRake"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.pitchforkRake()
        r.position = SCNVector3(p.x - 2.8, 0, p.z + 0.7)
        r.eulerAngles.z = -0.15
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htPitchGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchGloves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let g = GeometryKit3D.pitchforkGlove(index: i)
            g.position = SCNVector3(p.x - 3.8 + Float(i) * 0.15, 0.02, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    

    }
    private static func addManure(on root: SCNNode) {
        if root.childNode(withName: "htPitchManure", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchManure"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.pitchforkManurePile()
        m.position = SCNVector3(p.x - 4.0, 0, p.z + 0.9)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htPitchBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchBucket"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.pitchforkBucket()
        b.position = SCNVector3(p.x - 3.1, 0, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htPitchMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchMat"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.pitchforkMat()
        m.position = SCNVector3(p.x - 3.5, 0, p.z + 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPitchShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.pitchforkShadow()
        s.position = SCNVector3(p.x - 3.5, 0.01, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishPitchforkMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htPitchHandle",
            "htPitchTines",
            "htPitchLean",
            "htPitchHay",
            "htPitchRack",
            "htPitchShovel",
            "htPitchRake",
            "htPitchGloves",
            "htPitchManure",
            "htPitchBucket",
            "htPitchMat",
            "htPitchShadow",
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
