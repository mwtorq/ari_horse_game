import SceneKit
import UIKit

/// Soft HT orchard ladder accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOrchardLadderLook3D {

    static func applyAll(on root: SCNNode) {
        addRails(on: root)
        addRungs(on: root)
        addFeet(on: root)
        addApples(on: root)
        addBasket(on: root)
        addLeaves(on: root)
        addProp(on: root)
        addRope(on: root)
        addCrate(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishOrchardLadderMaterials(on: root)
    }

    private static func addRails(on root: SCNNode) {
        if root.childNode(withName: "htOrchRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchRails"
        let p = WorldCoords3D.place(.orchard)
        let r = GeometryKit3D.orchardLadderRails()
        r.position = SCNVector3(p.x + 1.5, 0, p.z - 2.0)
        r.eulerAngles.z = -0.25
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addRungs(on root: SCNNode) {
        if root.childNode(withName: "htOrchRungs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchRungs"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<6 {
            let rung = GeometryKit3D.orchardLadderRung(index: i)
            rung.position = SCNVector3(p.x + 1.5, 0.35 + Float(i) * 0.35, p.z - 2.0)
            rung.eulerAngles.z = -0.25
            group.addChildNode(rung)
        }
        root.addChildNode(group)
    }

    private static func addFeet(on root: SCNNode) {
        if root.childNode(withName: "htOrchFeet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchFeet"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let f = GeometryKit3D.orchardLadderFoot(index: i)
            f.position = SCNVector3(p.x + 1.2 + Float(i) * 0.6, 0, p.z - 1.7)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addApples(on root: SCNNode) {
        if root.childNode(withName: "htOrchApples", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchApples"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let a = GeometryKit3D.orchardLadderApple(index: i)
            a.position = SCNVector3(p.x + 0.8 + Float(i) * 0.3, 0.08, p.z - 2.4)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htOrchBasket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchBasket"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.orchardLadderBasket()
        b.position = SCNVector3(p.x + 0.6, 0, p.z - 2.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOrchLeaves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.orchardLadderLeaf(index: i)
            l.position = SCNVector3(p.x + 1.0 + Float(i) * 0.2, 0.02, p.z - 2.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addProp(on root: SCNNode) {
        if root.childNode(withName: "htOrchProp", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchProp"
        let p = WorldCoords3D.place(.orchard)
        let prop = GeometryKit3D.orchardLadderProp()
        prop.position = SCNVector3(p.x + 1.9, 0, p.z - 2.3)
        group.addChildNode(prop)
        root.addChildNode(group)
    }

    private static func addRope(on root: SCNNode) {
        if root.childNode(withName: "htOrchRope", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchRope"
        let p = WorldCoords3D.place(.orchard)
        let rope = GeometryKit3D.orchardLadderRope()
        rope.position = SCNVector3(p.x + 1.5, 1.8, p.z - 2.0)
        group.addChildNode(rope)
        root.addChildNode(group)
    }

    private static func addCrate(on root: SCNNode) {
        if root.childNode(withName: "htOrchCrate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchCrate"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.orchardLadderCrate()
        c.position = SCNVector3(p.x + 2.4, 0, p.z - 1.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htOrchPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchPath"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.orchardLadderPath(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.5, 0, p.z - 1.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htOrchBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.orchardLadderBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htOrchShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchShadow"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.orchardLadderShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishOrchardLadderMaterials(on root: SCNNode) {
        let prefixes = ["htOrch"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
