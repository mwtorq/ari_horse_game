import SceneKit
import UIKit

/// Soft HT SoftRibbonClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOIBlooms(on: root)
        addIOIStems(on: root)
        addIOILeaves(on: root)
        addIOIBees(on: root)
        addIOIDew(on: root)
        addIOIGrass(on: root)
        addIOIButterfly(on: root)
        addIOIStone(on: root)
        addIOISoil(on: root)
        addIOICloth(on: root)
        addIOIBase(on: root)
        addIOIShadow(on: root)
        polishSoftRibbonClockBarnMossCrestMaterials(on: root)
    }

    private static func addIOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOIStems(on root: SCNNode) {
        if root.childNode(withName: "htIOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOIBees(on root: SCNNode) {
        if root.childNode(withName: "htIOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOIDew(on root: SCNNode) {
        if root.childNode(withName: "htIOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOIStone(on root: SCNNode) {
        if root.childNode(withName: "htIOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOISoil(on root: SCNNode) {
        if root.childNode(withName: "htIOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOICloth(on root: SCNNode) {
        if root.childNode(withName: "htIOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOIBase(on root: SCNNode) {
        if root.childNode(withName: "htIOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
