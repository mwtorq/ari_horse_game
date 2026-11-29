import SceneKit
import UIKit

/// Soft HT haynet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHayNetLook3D {

    static func applyAll(on root: SCNNode) {
        addBag(on: root)
        addMesh(on: root)
        addRing(on: root)
        addHook(on: root)
        addStrands(on: root)
        addFlakes(on: root)
        addSpares(on: root)
        addTag(on: root)
        addBale(on: root)
        addFork(on: root)
        addPath(on: root)
        addShadow(on: root)
        polishHayNetMaterials(on: root)
    

    }
    private static func addBag(on root: SCNNode) {
        if root.childNode(withName: "htHayNetBag", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayNetBag"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.hayNetBag()
        b.position = SCNVector3(p.x + 1.5, 0.8, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addMesh(on root: SCNNode) {
        if root.childNode(withName: "htHayNetMesh", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayNetMesh"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.hayNetMesh()
        m.position = SCNVector3(p.x + 1.5, 0.8, p.z + 2.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addRing(on root: SCNNode) {
        if root.childNode(withName: "htHayNetRing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayNetRing"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.hayNetRing()
        r.position = SCNVector3(p.x + 1.5, 1.9, p.z + 2.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htHayNetHook", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayNetHook"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.hayNetHook()
        h.position = SCNVector3(p.x + 1.5, 0, p.z + 2.5)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addStrands(on root: SCNNode) {
        if root.childNode(withName: "htHayStrands", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayStrands"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let s = GeometryKit3D.hayNetStrand(index: i)
            s.position = SCNVector3(p.x + 1.3 + Float(i) * 0.1, 0.5, p.z + 2.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addFlakes(on root: SCNNode) {
        if root.childNode(withName: "htHayFlakes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayFlakes"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let f = GeometryKit3D.hayNetLooseFlake(index: i)
            f.position = SCNVector3(p.x + 1.2 + Float(i) * 0.2, 0.02, p.z + 2.8)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addSpares(on root: SCNNode) {
        if root.childNode(withName: "htHaySpares", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHaySpares"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.hayNetSpare(index: i)
            s.position = SCNVector3(p.x + 2.2, Float(i) * 0.1, p.z + 2.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addTag(on root: SCNNode) {
        if root.childNode(withName: "htHayTag", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayTag"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.hayNetTag()
        t.position = SCNVector3(p.x + 1.5, 1.7, p.z + 2.6)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addBale(on root: SCNNode) {
        if root.childNode(withName: "htHayBaleBeside", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayBaleBeside"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.hayNetBaleBeside()
        b.position = SCNVector3(p.x + 2.4, 0, p.z + 2.6)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addFork(on root: SCNNode) {
        if root.childNode(withName: "htHayFork", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayFork"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.hayNetPitchfork()
        f.position = SCNVector3(p.x + 0.8, 0, p.z + 2.8)
        f.eulerAngles.z = 0.25
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHayPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.hayNetPathStone(index: i)
            s.position = SCNVector3(p.x + 1.5, 0, p.z + 3.2 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHayShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.hayNetShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z + 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishHayNetMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htHayNetBag",
            "htHayNetMesh",
            "htHayNetRing",
            "htHayNetHook",
            "htHayStrands",
            "htHayFlakes",
            "htHaySpares",
            "htHayTag",
            "htHayBaleBeside",
            "htHayFork",
            "htHayPath",
            "htHayShadow",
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
