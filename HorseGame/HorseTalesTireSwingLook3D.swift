import SceneKit
import UIKit

/// Soft HT TireSwing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTireSwingLook3D {

    static func applyAll(on root: SCNNode) {
        addTireSwing(on: root)
        addTireRopes(on: root)
        addTireBranch(on: root)
        addTireTrunk(on: root)
        addTireKnot(on: root)
        addTirePad(on: root)
        addTireLeaves(on: root)
        addTireToy(on: root)
        addTireMulch(on: root)
        addTireSign(on: root)
        addTireBase(on: root)
        addTireShadow(on: root)
        polishTireSwingMaterials(on: root)
    }

    private static func addTireSwing(on root: SCNNode) {
        if root.childNode(withName: "htTireSwing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireSwing"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.tireSwingTire()
        t.position = SCNVector3(p.x - 1.5, 0.7, p.z + 2.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTireRopes(on root: SCNNode) {
        if root.childNode(withName: "htTireRopes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireRopes"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let r = GeometryKit3D.tireSwingRope(index: i)
            r.position = SCNVector3(p.x - 1.5 + Float(i) * 0.15 - 0.07, 1.5, p.z + 2.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addTireBranch(on root: SCNNode) {
        if root.childNode(withName: "htTireBranch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireBranch"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.tireSwingBranch()
        b.position = SCNVector3(p.x - 1.5, 2.3, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTireTrunk(on root: SCNNode) {
        if root.childNode(withName: "htTireTrunk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireTrunk"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.tireSwingTrunk()
        t.position = SCNVector3(p.x - 2.5, 1.4, p.z + 2.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTireKnot(on root: SCNNode) {
        if root.childNode(withName: "htTireKnot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireKnot"
        let p = WorldCoords3D.place(.lawn)
        let k = GeometryKit3D.tireSwingKnot()
        k.position = SCNVector3(p.x - 1.5, 2.25, p.z + 2.0)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addTirePad(on root: SCNNode) {
        if root.childNode(withName: "htTirePad", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTirePad"
        let p = WorldCoords3D.place(.lawn)
        let p2 = GeometryKit3D.tireSwingSeatPad()
        p2.position = SCNVector3(p.x - 1.5, 0.55, p.z + 2.0)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addTireLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTireLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let l = GeometryKit3D.tireSwingLeaf(index: i)
            let a = Float(i) * 2.1
            l.position = SCNVector3(p.x - 2.5 + cos(a) * 0.4, 2.9, p.z + 2.0 + sin(a) * 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addTireToy(on root: SCNNode) {
        if root.childNode(withName: "htTireToy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireToy"
        let p = WorldCoords3D.place(.lawn)
        let toy = GeometryKit3D.tireSwingToy()
        toy.position = SCNVector3(p.x - 1.2, 0.1, p.z + 2.3)
        group.addChildNode(toy)
        root.addChildNode(group)
    }

    private static func addTireMulch(on root: SCNNode) {
        if root.childNode(withName: "htTireMulch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireMulch"
        let p = WorldCoords3D.place(.lawn)
        let m = GeometryKit3D.tireSwingMulch()
        m.position = SCNVector3(p.x - 1.5, 0.02, p.z + 2.0)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addTireSign(on root: SCNNode) {
        if root.childNode(withName: "htTireSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireSign"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.tireSwingSign()
        s.position = SCNVector3(p.x - 2.5, 1.5, p.z + 2.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTireBase(on root: SCNNode) {
        if root.childNode(withName: "htTireBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.tireSwingBase()
        b.position = SCNVector3(p.x - 1.8, 0.01, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTireShadow(on root: SCNNode) {
        if root.childNode(withName: "htTireShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTireShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.tireSwingShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 2.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishTireSwingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
