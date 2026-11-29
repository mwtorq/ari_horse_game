import SceneKit
import UIKit

/// Soft HT stalldoor accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStallDoorLook3D {

    static func applyAll(on root: SCNNode) {
        addPanel(on: root)
        addHinges(on: root)
        addLatch(on: root)
        addRail(on: root)
        addKick(on: root)
        addBars(on: root)
        addThresh(on: root)
        addWheels(on: root)
        addSign(on: root)
        addSlot(on: root)
        addStraw(on: root)
        addShadow(on: root)
        polishStallDoorMaterials(on: root)
    

    }
    private static func addPanel(on root: SCNNode) {
        if root.childNode(withName: "htStallDoor", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallDoor"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.stallDoorPanel()
        d.position = SCNVector3(p.x - 0.5, 0, p.z + 2.5)
        group.addChildNode(d)
        root.addChildNode(group)
    

    }
    private static func addHinges(on root: SCNNode) {
        if root.childNode(withName: "htStallHinges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallHinges"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.stallDoorHinge(index: i)
            h.position = SCNVector3(p.x - 1.1, 0.4 + Float(i) * 0.5, p.z + 2.5)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htStallLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallLatch"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.stallDoorLatch()
        l.position = SCNVector3(p.x + 0.05, 1.0, p.z + 2.55)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htStallRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallRail"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.stallDoorSlideRail()
        r.position = SCNVector3(p.x - 0.5, 0, p.z + 2.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addKick(on root: SCNNode) {
        if root.childNode(withName: "htStallKick", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallKick"
        let p = WorldCoords3D.place(.barn)
        let k = GeometryKit3D.stallDoorKickBoard()
        k.position = SCNVector3(p.x - 0.5, 0, p.z + 2.5)
        group.addChildNode(k)
        root.addChildNode(group)
    

    }
    private static func addBars(on root: SCNNode) {
        if root.childNode(withName: "htStallBars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallBars"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let b = GeometryKit3D.stallDoorWindowBar(index: i)
            b.position = SCNVector3(p.x - 0.9 + Float(i) * 0.2, 1.5, p.z + 2.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addThresh(on root: SCNNode) {
        if root.childNode(withName: "htStallThresh", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallThresh"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.stallDoorThreshold()
        t.position = SCNVector3(p.x - 0.5, 0, p.z + 2.7)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addWheels(on root: SCNNode) {
        if root.childNode(withName: "htStallWheels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallWheels"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let w = GeometryKit3D.stallDoorWheel(index: i)
            w.position = SCNVector3(p.x - 0.9 + Float(i) * 0.8, 1.7, p.z + 2.5)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htStallDoorSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallDoorSign"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.stallDoorSign()
        s.position = SCNVector3(p.x - 0.5, 1.2, p.z + 2.55)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addSlot(on root: SCNNode) {
        if root.childNode(withName: "htStallFeedSlot", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallFeedSlot"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.stallDoorFeedSlot()
        s.position = SCNVector3(p.x - 0.5, 0.7, p.z + 2.55)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addStraw(on root: SCNNode) {
        if root.childNode(withName: "htStallStraw", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallStraw"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.stallDoorStraw(index: i)
            s.position = SCNVector3(p.x - 0.7 + Float(i) * 0.2, 0.02, p.z + 2.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htStallDoorShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallDoorShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.stallDoorShadow()
        s.position = SCNVector3(p.x - 0.5, 0.01, p.z + 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishStallDoorMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htStallDoor",
            "htStallHinges",
            "htStallLatch",
            "htStallRail",
            "htStallKick",
            "htStallBars",
            "htStallThresh",
            "htStallWheels",
            "htStallDoorSign",
            "htStallFeedSlot",
            "htStallStraw",
            "htStallDoorShadow",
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
