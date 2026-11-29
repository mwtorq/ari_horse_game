import SceneKit
import UIKit

/// Soft HT SoftCaloplacaFormCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaloplacaFormCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCgwBlooms(on: root)
        addCgwStems(on: root)
        addCgwLeaves(on: root)
        addCgwBees(on: root)
        addCgwDew(on: root)
        addCgwGrass(on: root)
        addCgwButterfly(on: root)
        addCgwStone(on: root)
        addCgwSoil(on: root)
        addCgwCloth(on: root)
        addCgwBase(on: root)
        addCgwShadow(on: root)
        polishSoftCaloplacaFormCrestMaterials(on: root)
    }

    private static func addCgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaloplacaFormCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgwStems(on root: SCNNode) {
        if root.childNode(withName: "htCgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaloplacaFormCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaloplacaFormCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCgwBees(on root: SCNNode) {
        if root.childNode(withName: "htCgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaloplacaFormCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgwDew(on root: SCNNode) {
        if root.childNode(withName: "htCgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaloplacaFormCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaloplacaFormCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaloplacaFormCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgwStone(on root: SCNNode) {
        if root.childNode(withName: "htCgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaloplacaFormCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaloplacaFormCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaloplacaFormCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgwBase(on root: SCNNode) {
        if root.childNode(withName: "htCgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaloplacaFormCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaloplacaFormCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaloplacaFormCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
