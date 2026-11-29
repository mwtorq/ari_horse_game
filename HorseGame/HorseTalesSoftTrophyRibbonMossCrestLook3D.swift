import SceneKit
import UIKit

/// Soft HT SoftTrophyRibbonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyRibbonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOXBlooms(on: root)
        addIOXStems(on: root)
        addIOXLeaves(on: root)
        addIOXBees(on: root)
        addIOXDew(on: root)
        addIOXGrass(on: root)
        addIOXButterfly(on: root)
        addIOXStone(on: root)
        addIOXSoil(on: root)
        addIOXCloth(on: root)
        addIOXBase(on: root)
        addIOXShadow(on: root)
        polishSoftTrophyRibbonMossCrestMaterials(on: root)
    }

    private static func addIOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyRibbonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOXStems(on root: SCNNode) {
        if root.childNode(withName: "htIOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyRibbonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyRibbonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOXBees(on root: SCNNode) {
        if root.childNode(withName: "htIOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyRibbonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOXDew(on root: SCNNode) {
        if root.childNode(withName: "htIOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyRibbonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyRibbonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyRibbonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOXStone(on root: SCNNode) {
        if root.childNode(withName: "htIOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyRibbonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyRibbonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyRibbonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOXBase(on root: SCNNode) {
        if root.childNode(withName: "htIOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyRibbonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyRibbonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyRibbonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
