import SceneKit
import UIKit

/// Soft HT GoldenrodSpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGoldenrodSprayLook3D {

    static func applyAll(on root: SCNNode) {
        addGldBlooms(on: root)
        addGldStems(on: root)
        addGldLeaves(on: root)
        addGldBees(on: root)
        addGldDew(on: root)
        addGldGrass(on: root)
        addGldButterfly(on: root)
        addGldStone(on: root)
        addGldSoil(on: root)
        addGldCloth(on: root)
        addGldBase(on: root)
        addGldShadow(on: root)
        polishGoldenrodSprayMaterials(on: root)
    }

    private static func addGldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.goldenrodSprayBloom(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.3, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGldStems(on root: SCNNode) {
        if root.childNode(withName: "htGldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.goldenrodSprayStem(index: i)
            st.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.15, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.goldenrodSprayLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.32999999999999996, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGldBees(on root: SCNNode) {
        if root.childNode(withName: "htGldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.goldenrodSprayBee(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.4, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGldDew(on root: SCNNode) {
        if root.childNode(withName: "htGldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.goldenrodSprayDew(index: i)
            d.position = SCNVector3(p.x + 0.8 + Float(i) * 0.08, 0.18, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGldGrass(on root: SCNNode) {
        if root.childNode(withName: "htGldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.goldenrodSprayGrass(index: i)
            g.position = SCNVector3(p.x + 0.65 + Float(i) * 0.1, 0.32, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.goldenrodSprayButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.2, 0.46, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGldStone(on root: SCNNode) {
        if root.childNode(withName: "htGldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.goldenrodSprayStone(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGldSoil(on root: SCNNode) {
        if root.childNode(withName: "htGldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.goldenrodSpraySoil()
        so.position = SCNVector3(p.x + 0.9, 0.03, p.z + -0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addGldCloth(on root: SCNNode) {
        if root.childNode(withName: "htGldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.goldenrodSprayCloth()
        c.position = SCNVector3(p.x + 0.9, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGldBase(on root: SCNNode) {
        if root.childNode(withName: "htGldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.goldenrodSprayBase()
        b.position = SCNVector3(p.x + 0.9, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGldShadow(on root: SCNNode) {
        if root.childNode(withName: "htGldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGldShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.goldenrodSprayShadow()
        sh.position = SCNVector3(p.x + 0.9, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGoldenrodSprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
