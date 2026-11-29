import SceneKit
import UIKit

/// Soft HT SoftRibbonBowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOPBlooms(on: root)
        addIOPStems(on: root)
        addIOPLeaves(on: root)
        addIOPBees(on: root)
        addIOPDew(on: root)
        addIOPGrass(on: root)
        addIOPButterfly(on: root)
        addIOPStone(on: root)
        addIOPSoil(on: root)
        addIOPCloth(on: root)
        addIOPBase(on: root)
        addIOPShadow(on: root)
        polishSoftRibbonBowBarnMossCrestMaterials(on: root)
    }

    private static func addIOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOPStems(on root: SCNNode) {
        if root.childNode(withName: "htIOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOPBees(on root: SCNNode) {
        if root.childNode(withName: "htIOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOPDew(on root: SCNNode) {
        if root.childNode(withName: "htIOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOPStone(on root: SCNNode) {
        if root.childNode(withName: "htIOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonBowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonBowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOPBase(on root: SCNNode) {
        if root.childNode(withName: "htIOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonBowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonBowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
