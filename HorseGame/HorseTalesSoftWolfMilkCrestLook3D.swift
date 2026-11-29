import SceneKit
import UIKit

/// Soft HT SoftWolfMilkCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWolfMilkCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNpwBlooms(on: root)
        addNpwStems(on: root)
        addNpwLeaves(on: root)
        addNpwBees(on: root)
        addNpwDew(on: root)
        addNpwGrass(on: root)
        addNpwButterfly(on: root)
        addNpwStone(on: root)
        addNpwSoil(on: root)
        addNpwCloth(on: root)
        addNpwBase(on: root)
        addNpwShadow(on: root)
        polishSoftWolfMilkCrestMaterials(on: root)
    }

    private static func addNpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWolfMilkCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpwStems(on root: SCNNode) {
        if root.childNode(withName: "htNpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWolfMilkCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWolfMilkCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNpwBees(on root: SCNNode) {
        if root.childNode(withName: "htNpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWolfMilkCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpwDew(on root: SCNNode) {
        if root.childNode(withName: "htNpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWolfMilkCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWolfMilkCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWolfMilkCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpwStone(on root: SCNNode) {
        if root.childNode(withName: "htNpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWolfMilkCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWolfMilkCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWolfMilkCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpwBase(on root: SCNNode) {
        if root.childNode(withName: "htNpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWolfMilkCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWolfMilkCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWolfMilkCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
