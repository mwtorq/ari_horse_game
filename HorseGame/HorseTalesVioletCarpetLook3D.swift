import SceneKit
import UIKit

/// Soft HT VioletCarpet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesVioletCarpetLook3D {

    static func applyAll(on root: SCNNode) {
        addVlcBlooms(on: root)
        addVlcStems(on: root)
        addVlcLeaves(on: root)
        addVlcBees(on: root)
        addVlcDew(on: root)
        addVlcGrass(on: root)
        addVlcButterfly(on: root)
        addVlcStone(on: root)
        addVlcSoil(on: root)
        addVlcCloth(on: root)
        addVlcBase(on: root)
        addVlcShadow(on: root)
        polishVioletCarpetMaterials(on: root)
    }

    private static func addVlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.violetCarpetBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.05, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlcStems(on root: SCNNode) {
        if root.childNode(withName: "htVlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.violetCarpetStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.02, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.violetCarpetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.08, p.z + -0.39999999999999997)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVlcBees(on root: SCNNode) {
        if root.childNode(withName: "htVlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.violetCarpetBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.12, p.z + -0.24999999999999997)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlcDew(on root: SCNNode) {
        if root.childNode(withName: "htVlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.violetCarpetDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.03, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htVlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.violetCarpetGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.07, p.z + -0.44999999999999996)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.violetCarpetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.18, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlcStone(on root: SCNNode) {
        if root.childNode(withName: "htVlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.violetCarpetStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.19999999999999998)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htVlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.violetCarpetSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addVlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htVlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.violetCarpetCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addVlcBase(on root: SCNNode) {
        if root.childNode(withName: "htVlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.violetCarpetBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addVlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htVlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlcShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.violetCarpetShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishVioletCarpetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
