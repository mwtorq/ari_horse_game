import SceneKit
import UIKit

/// Soft HT barrelpad accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBarrelPadLook3D {

    static func applyAll(on root: SCNNode) {
        addPads(on: root)
        addBarrels(on: root)
        addCones(on: root)
        addDust(on: root)
        addNumbers(on: root)
        addFlags(on: root)
        addFence(on: root)
        addBucket(on: root)
        addPath(on: root)
        addClover(on: root)
        addTimer(on: root)
        addShadow(on: root)
        polishBarrelPadMaterials(on: root)
    

    }
    private static func addPads(on root: SCNNode) {
        if root.childNode(withName: "htBarrelPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelPads"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<3 {
            let pad = GeometryKit3D.barrelPadDisc(index: i)
            let ang = Float(i) * 2.1
            pad.position = SCNVector3(p.x + cos(ang) * 3.0, 0, p.z + sin(ang) * 3.0)
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    

    }
    private static func addBarrels(on root: SCNNode) {
        if root.childNode(withName: "htBarrelBodies", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelBodies"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<3 {
            let b = GeometryKit3D.barrelPadBarrel(index: i)
            let ang = Float(i) * 2.1
            b.position = SCNVector3(p.x + cos(ang) * 3.0, 0, p.z + sin(ang) * 3.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htBarrelCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelCones"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<4 {
            let c = GeometryKit3D.barrelPadCone(index: i)
            c.position = SCNVector3(p.x - 1.5 + Float(i) * 1.0, 0, p.z - 4.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addDust(on root: SCNNode) {
        if root.childNode(withName: "htBarrelDust", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelDust"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<3 {
            let d = GeometryKit3D.barrelPadDust(index: i)
            let ang = Float(i) * 2.1
            d.position = SCNVector3(p.x + cos(ang) * 2.5, 0.05, p.z + sin(ang) * 2.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    

    }
    private static func addNumbers(on root: SCNNode) {
        if root.childNode(withName: "htBarrelNumbers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelNumbers"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<3 {
            let n = GeometryKit3D.barrelPadNumber(index: i)
            let ang = Float(i) * 2.1
            n.position = SCNVector3(p.x + cos(ang) * 3.0, 0.9, p.z + sin(ang) * 3.0)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htBarrelFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelFlags"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<2 {
            let f = GeometryKit3D.barrelPadFlag(index: i)
            f.position = SCNVector3(p.x + (i == 0 ? -4.0 : 4.0), 0, p.z)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htBarrelFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelFence"
        let p = WorldCoords3D.place(.barrelArena)
        let f = GeometryKit3D.barrelPadFence()
        f.position = SCNVector3(p.x, 0, p.z + 5.0)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htBarrelBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelBucket"
        let p = WorldCoords3D.place(.barrelArena)
        let b = GeometryKit3D.barrelPadBucket()
        b.position = SCNVector3(p.x + 4.5, 0, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htBarrelPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelPath"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<4 {
            let s = GeometryKit3D.barrelPadPath(index: i)
            s.position = SCNVector3(p.x, 0, p.z - 5.0 - Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addClover(on root: SCNNode) {
        if root.childNode(withName: "htBarrelClover", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelClover"
        let p = WorldCoords3D.place(.barrelArena)
        let c = GeometryKit3D.barrelPadClover()
        c.position = SCNVector3(p.x, 0, p.z)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addTimer(on root: SCNNode) {
        if root.childNode(withName: "htBarrelTimer", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelTimer"
        let p = WorldCoords3D.place(.barrelArena)
        let t = GeometryKit3D.barrelPadTimer()
        t.position = SCNVector3(p.x - 4.5, 0, p.z - 1.0)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBarrelShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelShadow"
        let p = WorldCoords3D.place(.barrelArena)
        let s = GeometryKit3D.barrelPadShadow()
        s.position = SCNVector3(p.x, 0.01, p.z)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishBarrelPadMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htBarrelPads",
            "htBarrelBodies",
            "htBarrelCones",
            "htBarrelDust",
            "htBarrelNumbers",
            "htBarrelFlags",
            "htBarrelFence",
            "htBarrelBucket",
            "htBarrelPath",
            "htBarrelClover",
            "htBarrelTimer",
            "htBarrelShadow",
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
