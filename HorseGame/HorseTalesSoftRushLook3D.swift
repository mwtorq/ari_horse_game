import SceneKit
import UIKit

/// Soft HT SoftRush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRushLook3D {

    static func applyAll(on root: SCNNode) {
        addSruBlooms(on: root)
        addSruStems(on: root)
        addSruLeaves(on: root)
        addSruBees(on: root)
        addSruDew(on: root)
        addSruGrass(on: root)
        addSruButterfly(on: root)
        addSruStone(on: root)
        addSruSoil(on: root)
        addSruCloth(on: root)
        addSruBase(on: root)
        addSruShadow(on: root)
        polishSoftRushMaterials(on: root)
    }

    private static func addSruBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSruBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRushBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.26, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSruStems(on root: SCNNode) {
        if root.childNode(withName: "htSruStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRushStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.13, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSruLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSruLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRushLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.29, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSruBees(on root: SCNNode) {
        if root.childNode(withName: "htSruBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRushBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.36, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSruDew(on root: SCNNode) {
        if root.childNode(withName: "htSruDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRushDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.14, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSruGrass(on root: SCNNode) {
        if root.childNode(withName: "htSruGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRushGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.28, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSruButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSruButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRushButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.42, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSruStone(on root: SCNNode) {
        if root.childNode(withName: "htSruStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRushStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSruSoil(on root: SCNNode) {
        if root.childNode(withName: "htSruSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.softRushSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSruCloth(on root: SCNNode) {
        if root.childNode(withName: "htSruCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.softRushCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSruBase(on root: SCNNode) {
        if root.childNode(withName: "htSruBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.softRushBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSruShadow(on root: SCNNode) {
        if root.childNode(withName: "htSruShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSruShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.softRushShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftRushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
