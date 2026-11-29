import SceneKit
import UIKit

/// Soft HT watertroughexpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWaterTroughExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addBasin(on: root)
        addLegs(on: root)
        addFloat(on: root)
        addPipe(on: root)
        addValve(on: root)
        addAlgae(on: root)
        addDrain(on: root)
        addBrush(on: root)
        addSplash(on: root)
        addLid(on: root)
        addSign(on: root)
        addShadow(on: root)
        polishWaterTroughExpandMaterials(on: root)
    

    }
    private static func addBasin(on root: SCNNode) {
        if root.childNode(withName: "htTroughBasin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughBasin"
        let p = WorldCoords3D.place(.washRack)
        let b = GeometryKit3D.troughExpandBasin()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addLegs(on root: SCNNode) {
        if root.childNode(withName: "htTroughLegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughLegs"
        let p = WorldCoords3D.place(.washRack)
        let l = GeometryKit3D.troughExpandLegs()
        l.position = SCNVector3(p.x + 1.5, 0, p.z - 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addFloat(on root: SCNNode) {
        if root.childNode(withName: "htTroughFloat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughFloat"
        let p = WorldCoords3D.place(.washRack)
        let f = GeometryKit3D.troughExpandFloat()
        f.position = SCNVector3(p.x + 1.5, 0.5, p.z - 1.5)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addPipe(on root: SCNNode) {
        if root.childNode(withName: "htTroughPipe", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughPipe"
        let p = WorldCoords3D.place(.washRack)
        let pipe = GeometryKit3D.troughExpandPipe()
        pipe.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(pipe)
        root.addChildNode(group)
    

    }
    private static func addValve(on root: SCNNode) {
        if root.childNode(withName: "htTroughValve", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughValve"
        let p = WorldCoords3D.place(.washRack)
        let v = GeometryKit3D.troughExpandValve()
        v.position = SCNVector3(p.x + 2.55, 0.5, p.z - 1.5)
        group.addChildNode(v)
        root.addChildNode(group)
    

    }
    private static func addAlgae(on root: SCNNode) {
        if root.childNode(withName: "htTroughAlgae", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughAlgae"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let a = GeometryKit3D.troughExpandAlgae(index: i)
            a.position = SCNVector3(p.x + 1.0 + Float(i) * 0.4, 0.55, p.z - 1.25)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    

    }
    private static func addDrain(on root: SCNNode) {
        if root.childNode(withName: "htTroughDrain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughDrain"
        let p = WorldCoords3D.place(.washRack)
        let d = GeometryKit3D.troughExpandDrain()
        d.position = SCNVector3(p.x + 0.7, 0.2, p.z - 1.5)
        group.addChildNode(d)
        root.addChildNode(group)
    

    }
    private static func addBrush(on root: SCNNode) {
        if root.childNode(withName: "htTroughBrush", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughBrush"
        let p = WorldCoords3D.place(.washRack)
        let b = GeometryKit3D.troughExpandBrush()
        b.position = SCNVector3(p.x + 2.3, 0, p.z - 1.1)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addSplash(on root: SCNNode) {
        if root.childNode(withName: "htTroughSplash", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughSplash"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let s = GeometryKit3D.troughExpandSplash(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i) * 0.35, 0.01, p.z - 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htTroughLid", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughLid"
        let p = WorldCoords3D.place(.washRack)
        let l = GeometryKit3D.troughExpandLid()
        l.position = SCNVector3(p.x + 0.5, 0.6, p.z - 1.8)
        l.eulerAngles.x = -0.3
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htTroughSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughSign"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.troughExpandSign()
        s.position = SCNVector3(p.x + 2.8, 0, p.z - 1.8)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htTroughShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTroughShadow"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.troughExpandShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishWaterTroughExpandMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htTroughBasin",
            "htTroughLegs",
            "htTroughFloat",
            "htTroughPipe",
            "htTroughValve",
            "htTroughAlgae",
            "htTroughDrain",
            "htTroughBrush",
            "htTroughSplash",
            "htTroughLid",
            "htTroughSign",
            "htTroughShadow",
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
