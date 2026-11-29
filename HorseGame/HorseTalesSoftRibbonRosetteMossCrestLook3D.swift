import SceneKit
import UIKit

/// Soft HT SoftRibbonRosetteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonRosetteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOQBlooms(on: root)
        addIOQStems(on: root)
        addIOQLeaves(on: root)
        addIOQBees(on: root)
        addIOQDew(on: root)
        addIOQGrass(on: root)
        addIOQButterfly(on: root)
        addIOQStone(on: root)
        addIOQSoil(on: root)
        addIOQCloth(on: root)
        addIOQBase(on: root)
        addIOQShadow(on: root)
        polishSoftRibbonRosetteMossCrestMaterials(on: root)
    }

    private static func addIOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonRosetteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOQStems(on root: SCNNode) {
        if root.childNode(withName: "htIOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonRosetteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonRosetteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOQBees(on root: SCNNode) {
        if root.childNode(withName: "htIOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonRosetteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOQDew(on root: SCNNode) {
        if root.childNode(withName: "htIOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonRosetteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonRosetteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonRosetteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOQStone(on root: SCNNode) {
        if root.childNode(withName: "htIOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonRosetteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonRosetteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonRosetteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOQBase(on root: SCNNode) {
        if root.childNode(withName: "htIOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonRosetteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonRosetteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonRosetteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
