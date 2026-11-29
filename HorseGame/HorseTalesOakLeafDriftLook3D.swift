import SceneKit
import UIKit

/// Soft HT OakLeafDrift accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOakLeafDriftLook3D {

    static func applyAll(on root: SCNNode) {
        addOakBlooms(on: root)
        addOakStems(on: root)
        addOakLeaves(on: root)
        addOakBees(on: root)
        addOakDew(on: root)
        addOakGrass(on: root)
        addOakButterfly(on: root)
        addOakStone(on: root)
        addOakSoil(on: root)
        addOakCloth(on: root)
        addOakBase(on: root)
        addOakShadow(on: root)
        polishOakLeafDriftMaterials(on: root)
    }

    private static func addOakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.oakLeafDriftBloom(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.08, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOakStems(on root: SCNNode) {
        if root.childNode(withName: "htOakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.oakLeafDriftStem(index: i)
            s.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.04, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addOakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.oakLeafDriftLeaf(index: i)
            l.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.08, p.z + -0.8500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOakBees(on root: SCNNode) {
        if root.childNode(withName: "htOakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.oakLeafDriftBee(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.12, 0.2, p.z + -0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOakDew(on root: SCNNode) {
        if root.childNode(withName: "htOakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.oakLeafDriftDew(index: i)
            d.position = SCNVector3(p.x + 0.8500000000000001 + Float(i) * 0.08, 0.06, p.z + -0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOakGrass(on root: SCNNode) {
        if root.childNode(withName: "htOakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.oakLeafDriftGrass(index: i)
            g.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.1, 0.1, p.z + -0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.oakLeafDriftButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.2, 0.26, p.z + -0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOakStone(on root: SCNNode) {
        if root.childNode(withName: "htOakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.oakLeafDriftStone(index: i)
            s.position = SCNVector3(p.x + 0.65 + Float(i) * 0.18, 0.05, p.z + -0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addOakSoil(on root: SCNNode) {
        if root.childNode(withName: "htOakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.oakLeafDriftSoil()
        s.position = SCNVector3(p.x + 0.9500000000000001, 0.03, p.z + -0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addOakCloth(on root: SCNNode) {
        if root.childNode(withName: "htOakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.oakLeafDriftCloth()
        c.position = SCNVector3(p.x + 0.9500000000000001, 0.04, p.z + -0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addOakBase(on root: SCNNode) {
        if root.childNode(withName: "htOakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.oakLeafDriftBase()
        b.position = SCNVector3(p.x + 0.9500000000000001, 0.01, p.z + -0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addOakShadow(on root: SCNNode) {
        if root.childNode(withName: "htOakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOakShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.oakLeafDriftShadow()
        sh.position = SCNVector3(p.x + 0.9500000000000001, 0.005, p.z + -0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishOakLeafDriftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
