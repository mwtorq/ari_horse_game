import SceneKit
import UIKit

/// Soft HT SoftRibbonBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINXBlooms(on: root)
        addINXStems(on: root)
        addINXLeaves(on: root)
        addINXBees(on: root)
        addINXDew(on: root)
        addINXGrass(on: root)
        addINXButterfly(on: root)
        addINXStone(on: root)
        addINXSoil(on: root)
        addINXCloth(on: root)
        addINXBase(on: root)
        addINXShadow(on: root)
        polishSoftRibbonBagBarnMossCrestMaterials(on: root)
    }

    private static func addINXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINXStems(on root: SCNNode) {
        if root.childNode(withName: "htINXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINXBees(on root: SCNNode) {
        if root.childNode(withName: "htINXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINXDew(on root: SCNNode) {
        if root.childNode(withName: "htINXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINXGrass(on root: SCNNode) {
        if root.childNode(withName: "htINXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINXStone(on root: SCNNode) {
        if root.childNode(withName: "htINXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINXSoil(on root: SCNNode) {
        if root.childNode(withName: "htINXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINXCloth(on root: SCNNode) {
        if root.childNode(withName: "htINXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINXBase(on root: SCNNode) {
        if root.childNode(withName: "htINXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINXShadow(on root: SCNNode) {
        if root.childNode(withName: "htINXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
