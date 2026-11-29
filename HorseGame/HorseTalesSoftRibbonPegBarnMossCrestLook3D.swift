import SceneKit
import UIKit

/// Soft HT SoftRibbonPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOGBlooms(on: root)
        addIOGStems(on: root)
        addIOGLeaves(on: root)
        addIOGBees(on: root)
        addIOGDew(on: root)
        addIOGGrass(on: root)
        addIOGButterfly(on: root)
        addIOGStone(on: root)
        addIOGSoil(on: root)
        addIOGCloth(on: root)
        addIOGBase(on: root)
        addIOGShadow(on: root)
        polishSoftRibbonPegBarnMossCrestMaterials(on: root)
    }

    private static func addIOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOGStems(on root: SCNNode) {
        if root.childNode(withName: "htIOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOGBees(on root: SCNNode) {
        if root.childNode(withName: "htIOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOGDew(on root: SCNNode) {
        if root.childNode(withName: "htIOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOGStone(on root: SCNNode) {
        if root.childNode(withName: "htIOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOGBase(on root: SCNNode) {
        if root.childNode(withName: "htIOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRibbonPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
