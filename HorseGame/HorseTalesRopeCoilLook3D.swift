import SceneKit
import UIKit

/// Soft HT RopeCoil accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRopeCoilLook3D {

    static func applyAll(on root: SCNNode) {
        addRopeRings(on: root)
        addRopeStack(on: root)
        addRopeEnds(on: root)
        addRopeKnot(on: root)
        addRopePegs(on: root)
        addRopeHook(on: root)
        addRopeCrate(on: root)
        addRopeFrays(on: root)
        addRopeBuoy(on: root)
        addRopeCloth(on: root)
        addRopeBase(on: root)
        addRopeShadow(on: root)
        polishRopeCoilMaterials(on: root)
    }

    private static func addRopeRings(on root: SCNNode) {
        if root.childNode(withName: "htRopeRings", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeRings"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let r = GeometryKit3D.ropeCoilRing(index: i)
            r.position = SCNVector3(p.x + 1.0, 0.08 + Float(i) * 0.05, p.z - 0.4)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addRopeStack(on root: SCNNode) {
        if root.childNode(withName: "htRopeStack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeStack"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.ropeCoilStack()
        s.position = SCNVector3(p.x + 1.0, 0.2, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addRopeEnds(on root: SCNNode) {
        if root.childNode(withName: "htRopeEnds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeEnds"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let e = GeometryKit3D.ropeCoilEnd(index: i)
            e.position = SCNVector3(p.x + 1.15 + Float(i) * 0.08, 0.15, p.z - 0.35)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addRopeKnot(on root: SCNNode) {
        if root.childNode(withName: "htRopeKnot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeKnot"
        let p = WorldCoords3D.place(.beach)
        let k = GeometryKit3D.ropeCoilKnot()
        k.position = SCNVector3(p.x + 1.15, 0.25, p.z - 0.4)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addRopePegs(on root: SCNNode) {
        if root.childNode(withName: "htRopePegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopePegs"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let peg = GeometryKit3D.ropeCoilPeg(index: i)
            peg.position = SCNVector3(p.x + 0.85 + Float(i) * 0.3, 0.15, p.z - 0.3)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addRopeHook(on root: SCNNode) {
        if root.childNode(withName: "htRopeHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeHook"
        let p = WorldCoords3D.place(.beach)
        let h = GeometryKit3D.ropeCoilHook()
        h.position = SCNVector3(p.x + 0.85, 0.3, p.z - 0.4)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addRopeCrate(on root: SCNNode) {
        if root.childNode(withName: "htRopeCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeCrate"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.ropeCoilCrate()
        c.position = SCNVector3(p.x + 1.3, 0.15, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addRopeFrays(on root: SCNNode) {
        if root.childNode(withName: "htRopeFrays", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeFrays"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let f = GeometryKit3D.ropeCoilFray(index: i)
            f.position = SCNVector3(p.x + 0.9 + Float(i) * 0.06, 0.3, p.z - 0.45)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addRopeBuoy(on root: SCNNode) {
        if root.childNode(withName: "htRopeBuoy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeBuoy"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.ropeCoilBuoy()
        b.position = SCNVector3(p.x + 0.8, 0.12, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRopeCloth(on root: SCNNode) {
        if root.childNode(withName: "htRopeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.ropeCoilCloth()
        c.position = SCNVector3(p.x + 1.0, 0.04, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addRopeBase(on root: SCNNode) {
        if root.childNode(withName: "htRopeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.ropeCoilBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRopeShadow(on root: SCNNode) {
        if root.childNode(withName: "htRopeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRopeShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.ropeCoilShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishRopeCoilMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
