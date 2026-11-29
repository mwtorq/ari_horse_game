import SceneKit
import UIKit

/// Soft HT SoftRibbonSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOHBlooms(on: root)
        addIOHStems(on: root)
        addIOHLeaves(on: root)
        addIOHBees(on: root)
        addIOHDew(on: root)
        addIOHGrass(on: root)
        addIOHButterfly(on: root)
        addIOHStone(on: root)
        addIOHSoil(on: root)
        addIOHCloth(on: root)
        addIOHBase(on: root)
        addIOHShadow(on: root)
        polishSoftRibbonSignBarnMossCrestMaterials(on: root)
    }

    private static func addIOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOHStems(on root: SCNNode) {
        if root.childNode(withName: "htIOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOHBees(on root: SCNNode) {
        if root.childNode(withName: "htIOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOHDew(on root: SCNNode) {
        if root.childNode(withName: "htIOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOHStone(on root: SCNNode) {
        if root.childNode(withName: "htIOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOHBase(on root: SCNNode) {
        if root.childNode(withName: "htIOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
