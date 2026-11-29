import SceneKit
import UIKit

/// Soft HT SoftRibbonBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINYBlooms(on: root)
        addINYStems(on: root)
        addINYLeaves(on: root)
        addINYBees(on: root)
        addINYDew(on: root)
        addINYGrass(on: root)
        addINYButterfly(on: root)
        addINYStone(on: root)
        addINYSoil(on: root)
        addINYCloth(on: root)
        addINYBase(on: root)
        addINYShadow(on: root)
        polishSoftRibbonBrushMossCrestMaterials(on: root)
    }

    private static func addINYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINYStems(on root: SCNNode) {
        if root.childNode(withName: "htINYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINYBees(on root: SCNNode) {
        if root.childNode(withName: "htINYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINYDew(on root: SCNNode) {
        if root.childNode(withName: "htINYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINYGrass(on root: SCNNode) {
        if root.childNode(withName: "htINYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINYStone(on root: SCNNode) {
        if root.childNode(withName: "htINYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINYSoil(on root: SCNNode) {
        if root.childNode(withName: "htINYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINYCloth(on root: SCNNode) {
        if root.childNode(withName: "htINYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINYBase(on root: SCNNode) {
        if root.childNode(withName: "htINYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINYShadow(on root: SCNNode) {
        if root.childNode(withName: "htINYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
