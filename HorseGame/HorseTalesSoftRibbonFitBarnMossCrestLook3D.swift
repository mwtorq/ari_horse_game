import SceneKit
import UIKit

/// Soft HT SoftRibbonFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOEBlooms(on: root)
        addIOEStems(on: root)
        addIOELeaves(on: root)
        addIOEBees(on: root)
        addIOEDew(on: root)
        addIOEGrass(on: root)
        addIOEButterfly(on: root)
        addIOEStone(on: root)
        addIOESoil(on: root)
        addIOECloth(on: root)
        addIOEBase(on: root)
        addIOEShadow(on: root)
        polishSoftRibbonFitBarnMossCrestMaterials(on: root)
    }

    private static func addIOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOEStems(on root: SCNNode) {
        if root.childNode(withName: "htIOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOEBees(on root: SCNNode) {
        if root.childNode(withName: "htIOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOEDew(on root: SCNNode) {
        if root.childNode(withName: "htIOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOEStone(on root: SCNNode) {
        if root.childNode(withName: "htIOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOESoil(on root: SCNNode) {
        if root.childNode(withName: "htIOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOECloth(on root: SCNNode) {
        if root.childNode(withName: "htIOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOEBase(on root: SCNNode) {
        if root.childNode(withName: "htIOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
