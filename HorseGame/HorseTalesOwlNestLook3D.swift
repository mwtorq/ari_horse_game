import SceneKit
import UIKit

/// Soft HT OwlNest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOwlNestLook3D {

    static func applyAll(on root: SCNNode) {
        addOwlNest(on: root)
        addOwlTwigs(on: root)
        addOwlBody(on: root)
        addOwlEyes(on: root)
        addOwlBranch(on: root)
        addOwlFeathers(on: root)
        addOwlEggs(on: root)
        addOwlLeaves(on: root)
        addOwlMoss(on: root)
        addOwlBeak(on: root)
        addOwlBase(on: root)
        addOwlShadow(on: root)
        polishOwlNestMaterials(on: root)
    }

    private static func addOwlNest(on root: SCNNode) {
        if root.childNode(withName: "htOwlNest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlNest"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.owlNestBowl()
        n.position = SCNVector3(p.x + 1.5, 1.8, p.z - 1.0)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addOwlTwigs(on root: SCNNode) {
        if root.childNode(withName: "htOwlTwigs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlTwigs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let t = GeometryKit3D.owlNestTwig(index: i)
            t.position = SCNVector3(p.x + 1.5 + Float(i) * 0.05 - 0.1, 1.85, p.z - 1.0)
            t.eulerAngles.y = Float(i) * 0.7
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addOwlBody(on root: SCNNode) {
        if root.childNode(withName: "htOwlBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlBody"
        let p = WorldCoords3D.place(.forest)
        let o = GeometryKit3D.owlNestOwl()
        o.position = SCNVector3(p.x + 1.5, 2.0, p.z - 1.0)
        group.addChildNode(o)
        root.addChildNode(group)
    }

    private static func addOwlEyes(on root: SCNNode) {
        if root.childNode(withName: "htOwlEyes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlEyes"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let e = GeometryKit3D.owlNestEye(index: i)
            e.position = SCNVector3(p.x + 1.45 + Float(i) * 0.1, 2.05, p.z - 0.9)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addOwlBranch(on root: SCNNode) {
        if root.childNode(withName: "htOwlBranch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlBranch"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.owlNestBranch()
        b.position = SCNVector3(p.x + 1.5, 1.7, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addOwlFeathers(on root: SCNNode) {
        if root.childNode(withName: "htOwlFeathers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlFeathers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.owlNestFeather(index: i)
            f.position = SCNVector3(p.x + 1.7 + Float(i) * 0.05, 1.75, p.z - 1.1)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addOwlEggs(on root: SCNNode) {
        if root.childNode(withName: "htOwlEggs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlEggs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let e = GeometryKit3D.owlNestEgg(index: i)
            e.position = SCNVector3(p.x + 1.45 + Float(i) * 0.08, 1.88, p.z - 1.05)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addOwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let l = GeometryKit3D.owlNestLeaf(index: i)
            l.position = SCNVector3(p.x + 1.3 + Float(i) * 0.1, 1.95, p.z - 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addOwlMoss(on root: SCNNode) {
        if root.childNode(withName: "htOwlMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlMoss"
        let p = WorldCoords3D.place(.forest)
        let m = GeometryKit3D.owlNestMoss()
        m.position = SCNVector3(p.x + 1.55, 1.78, p.z - 1.05)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addOwlBeak(on root: SCNNode) {
        if root.childNode(withName: "htOwlBeak", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlBeak"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.owlNestBeak()
        b.position = SCNVector3(p.x + 1.5, 1.98, p.z - 0.88)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addOwlBase(on root: SCNNode) {
        if root.childNode(withName: "htOwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.owlNestBase()
        b.position = SCNVector3(p.x + 1.5, 1.55, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addOwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htOwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwlShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.owlNestShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z - 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishOwlNestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
