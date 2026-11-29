import SceneKit
import UIKit

/// Soft HT PartridgeBerry accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPartridgeBerryLook3D {

    static func applyAll(on root: SCNNode) {
        addPtbBlooms(on: root)
        addPtbStems(on: root)
        addPtbLeaves(on: root)
        addPtbBees(on: root)
        addPtbDew(on: root)
        addPtbGrass(on: root)
        addPtbButterfly(on: root)
        addPtbStone(on: root)
        addPtbSoil(on: root)
        addPtbCloth(on: root)
        addPtbBase(on: root)
        addPtbShadow(on: root)
        polishPartridgeBerryMaterials(on: root)
    }

    private static func addPtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.partridgeBerryBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.06, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtbStems(on root: SCNNode) {
        if root.childNode(withName: "htPtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.partridgeBerryStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.03, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.partridgeBerryLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.09, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtbBees(on root: SCNNode) {
        if root.childNode(withName: "htPtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.partridgeBerryBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.12, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtbDew(on root: SCNNode) {
        if root.childNode(withName: "htPtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.partridgeBerryDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.04, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.partridgeBerryGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.08, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.partridgeBerryButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.18, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtbStone(on root: SCNNode) {
        if root.childNode(withName: "htPtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.partridgeBerryStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.partridgeBerrySoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.partridgeBerryCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPtbBase(on root: SCNNode) {
        if root.childNode(withName: "htPtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.partridgeBerryBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtbShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.partridgeBerryShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPartridgeBerryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
