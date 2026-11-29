import SceneKit
import UIKit

/// Soft HT SoftRibbonClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOSBlooms(on: root)
        addIOSStems(on: root)
        addIOSLeaves(on: root)
        addIOSBees(on: root)
        addIOSDew(on: root)
        addIOSGrass(on: root)
        addIOSButterfly(on: root)
        addIOSStone(on: root)
        addIOSSoil(on: root)
        addIOSCloth(on: root)
        addIOSBase(on: root)
        addIOSShadow(on: root)
        polishSoftRibbonClipBarnMossCrestMaterials(on: root)
    }

    private static func addIOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOSStems(on root: SCNNode) {
        if root.childNode(withName: "htIOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOSBees(on root: SCNNode) {
        if root.childNode(withName: "htIOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOSDew(on root: SCNNode) {
        if root.childNode(withName: "htIOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOSStone(on root: SCNNode) {
        if root.childNode(withName: "htIOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOSBase(on root: SCNNode) {
        if root.childNode(withName: "htIOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
