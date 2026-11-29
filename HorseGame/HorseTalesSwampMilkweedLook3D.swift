import SceneKit
import UIKit

/// Soft HT SwampMilkweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSwampMilkweedLook3D {

    static func applyAll(on root: SCNNode) {
        addSmwBlooms(on: root)
        addSmwStems(on: root)
        addSmwLeaves(on: root)
        addSmwBees(on: root)
        addSmwDew(on: root)
        addSmwGrass(on: root)
        addSmwButterfly(on: root)
        addSmwStone(on: root)
        addSmwSoil(on: root)
        addSmwCloth(on: root)
        addSmwBase(on: root)
        addSmwShadow(on: root)
        polishSwampMilkweedMaterials(on: root)
    }

    private static func addSmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.swampMilkweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.22, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmwStems(on root: SCNNode) {
        if root.childNode(withName: "htSmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.swampMilkweedStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.11, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.swampMilkweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.25, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmwBees(on root: SCNNode) {
        if root.childNode(withName: "htSmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.swampMilkweedBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.32, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmwDew(on root: SCNNode) {
        if root.childNode(withName: "htSmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.swampMilkweedDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.12, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.swampMilkweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.24, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.swampMilkweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.38, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmwStone(on root: SCNNode) {
        if root.childNode(withName: "htSmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.swampMilkweedStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.swampMilkweedSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.swampMilkweedCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSmwBase(on root: SCNNode) {
        if root.childNode(withName: "htSmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.swampMilkweedBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmwShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.swampMilkweedShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSwampMilkweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
