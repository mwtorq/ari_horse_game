import SceneKit
import UIKit

/// Soft HT GrapeHyacinth accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGrapeHyacinthLook3D {

    static func applyAll(on root: SCNNode) {
        addGhyBlooms(on: root)
        addGhyStems(on: root)
        addGhyLeaves(on: root)
        addGhyBees(on: root)
        addGhyDew(on: root)
        addGhyGrass(on: root)
        addGhyButterfly(on: root)
        addGhyStone(on: root)
        addGhySoil(on: root)
        addGhyCloth(on: root)
        addGhyBase(on: root)
        addGhyShadow(on: root)
        polishGrapeHyacinthMaterials(on: root)
    }

    private static func addGhyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGhyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.grapeHyacinthBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.12, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhyStems(on root: SCNNode) {
        if root.childNode(withName: "htGhyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.grapeHyacinthStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.06, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGhyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.grapeHyacinthLeaf(index: i)
            l.position = SCNVector3(p.x + -0.39999999999999997 + Float(i) * 0.12, 0.15, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGhyBees(on root: SCNNode) {
        if root.childNode(withName: "htGhyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.grapeHyacinthBee(index: i)
            b.position = SCNVector3(p.x + -0.24999999999999997 + Float(i) * 0.12, 0.2, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhyDew(on root: SCNNode) {
        if root.childNode(withName: "htGhyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.grapeHyacinthDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.07, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGhyGrass(on root: SCNNode) {
        if root.childNode(withName: "htGhyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.grapeHyacinthGrass(index: i)
            g.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.1, 0.13999999999999999, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGhyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGhyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.grapeHyacinthButterfly(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.2, 0.26, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhyStone(on root: SCNNode) {
        if root.childNode(withName: "htGhyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.grapeHyacinthStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhySoil(on root: SCNNode) {
        if root.childNode(withName: "htGhySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhySoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.grapeHyacinthSoil()
        so.position = SCNVector3(p.x + -0.19999999999999998, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addGhyCloth(on root: SCNNode) {
        if root.childNode(withName: "htGhyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.grapeHyacinthCloth()
        c.position = SCNVector3(p.x + -0.19999999999999998, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGhyBase(on root: SCNNode) {
        if root.childNode(withName: "htGhyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.grapeHyacinthBase()
        b.position = SCNVector3(p.x + -0.19999999999999998, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGhyShadow(on root: SCNNode) {
        if root.childNode(withName: "htGhyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhyShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.grapeHyacinthShadow()
        sh.position = SCNVector3(p.x + -0.19999999999999998, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGrapeHyacinthMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
