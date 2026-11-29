import SceneKit
import UIKit

/// Soft HT SoftLatticePanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatticePanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPsxBlooms(on: root)
        addPsxStems(on: root)
        addPsxLeaves(on: root)
        addPsxBees(on: root)
        addPsxDew(on: root)
        addPsxGrass(on: root)
        addPsxButterfly(on: root)
        addPsxStone(on: root)
        addPsxSoil(on: root)
        addPsxCloth(on: root)
        addPsxBase(on: root)
        addPsxShadow(on: root)
        polishSoftLatticePanelMossCrestMaterials(on: root)
    }

    private static func addPsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatticePanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsxStems(on root: SCNNode) {
        if root.childNode(withName: "htPsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatticePanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatticePanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsxBees(on root: SCNNode) {
        if root.childNode(withName: "htPsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatticePanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsxDew(on root: SCNNode) {
        if root.childNode(withName: "htPsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatticePanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatticePanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatticePanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsxStone(on root: SCNNode) {
        if root.childNode(withName: "htPsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatticePanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatticePanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatticePanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsxBase(on root: SCNNode) {
        if root.childNode(withName: "htPsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatticePanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatticePanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatticePanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
