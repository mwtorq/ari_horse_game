import SceneKit
import UIKit

/// Soft HT SoftRibbonLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOBBlooms(on: root)
        addIOBStems(on: root)
        addIOBLeaves(on: root)
        addIOBBees(on: root)
        addIOBDew(on: root)
        addIOBGrass(on: root)
        addIOBButterfly(on: root)
        addIOBStone(on: root)
        addIOBSoil(on: root)
        addIOBCloth(on: root)
        addIOBBase(on: root)
        addIOBShadow(on: root)
        polishSoftRibbonLabelMossCrestMaterials(on: root)
    }

    private static func addIOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOBStems(on root: SCNNode) {
        if root.childNode(withName: "htIOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOBBees(on root: SCNNode) {
        if root.childNode(withName: "htIOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOBDew(on root: SCNNode) {
        if root.childNode(withName: "htIOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOBStone(on root: SCNNode) {
        if root.childNode(withName: "htIOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOBBase(on root: SCNNode) {
        if root.childNode(withName: "htIOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
