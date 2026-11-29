import SceneKit
import UIKit

/// Soft HT Jewelweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJewelweedLook3D {

    static func applyAll(on root: SCNNode) {
        addJwlBlooms(on: root)
        addJwlStems(on: root)
        addJwlLeaves(on: root)
        addJwlBees(on: root)
        addJwlDew(on: root)
        addJwlGrass(on: root)
        addJwlButterfly(on: root)
        addJwlStone(on: root)
        addJwlSoil(on: root)
        addJwlCloth(on: root)
        addJwlBase(on: root)
        addJwlShadow(on: root)
        polishJewelweedMaterials(on: root)
    }

    private static func addJwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.jewelweedBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.12, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwlStems(on root: SCNNode) {
        if root.childNode(withName: "htJwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.jewelweedStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.06, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.jewelweedLeaf(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.15, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJwlBees(on root: SCNNode) {
        if root.childNode(withName: "htJwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.jewelweedBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.2, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwlDew(on root: SCNNode) {
        if root.childNode(withName: "htJwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.jewelweedDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.07, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htJwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.jewelweedGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.14, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.jewelweedButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.26, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwlStone(on root: SCNNode) {
        if root.childNode(withName: "htJwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.jewelweedStone(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htJwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.jewelweedSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addJwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htJwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.jewelweedCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addJwlBase(on root: SCNNode) {
        if root.childNode(withName: "htJwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.jewelweedBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addJwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htJwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwlShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.jewelweedShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishJewelweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
