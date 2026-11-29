import SceneKit
import UIKit

/// Soft HT SpringBeauty accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSpringBeautyLook3D {

    static func applyAll(on root: SCNNode) {
        addSpbBlooms(on: root)
        addSpbStems(on: root)
        addSpbLeaves(on: root)
        addSpbBees(on: root)
        addSpbDew(on: root)
        addSpbGrass(on: root)
        addSpbButterfly(on: root)
        addSpbStone(on: root)
        addSpbSoil(on: root)
        addSpbCloth(on: root)
        addSpbBase(on: root)
        addSpbShadow(on: root)
        polishSpringBeautyMaterials(on: root)
    }

    private static func addSpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.springBeautyBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.06, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpbStems(on root: SCNNode) {
        if root.childNode(withName: "htSpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.springBeautyStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.03, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.springBeautyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.09, p.z + 0.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpbBees(on root: SCNNode) {
        if root.childNode(withName: "htSpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.springBeautyBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.14, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpbDew(on root: SCNNode) {
        if root.childNode(withName: "htSpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.springBeautyDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.04, p.z + 0.7000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.springBeautyGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.08, p.z + 0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.springBeautyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.2, p.z + 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpbStone(on root: SCNNode) {
        if root.childNode(withName: "htSpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.springBeautyStone(index: i)
            st.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 0.8)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.springBeautySoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + 0.7000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.springBeautyCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + 0.7000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSpbBase(on root: SCNNode) {
        if root.childNode(withName: "htSpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.springBeautyBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + 0.7000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpbShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.springBeautyShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + 0.7000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSpringBeautyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
