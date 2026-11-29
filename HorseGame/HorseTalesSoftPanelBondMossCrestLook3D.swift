import SceneKit
import UIKit

/// Soft HT SoftPanelBondMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanelBondMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESGBlooms(on: root)
        addESGStems(on: root)
        addESGLeaves(on: root)
        addESGBees(on: root)
        addESGDew(on: root)
        addESGGrass(on: root)
        addESGButterfly(on: root)
        addESGStone(on: root)
        addESGSoil(on: root)
        addESGCloth(on: root)
        addESGBase(on: root)
        addESGShadow(on: root)
        polishSoftPanelBondMossCrestMaterials(on: root)
    }

    private static func addESGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanelBondMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESGStems(on root: SCNNode) {
        if root.childNode(withName: "htESGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanelBondMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanelBondMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESGBees(on root: SCNNode) {
        if root.childNode(withName: "htESGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanelBondMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESGDew(on root: SCNNode) {
        if root.childNode(withName: "htESGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanelBondMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESGGrass(on root: SCNNode) {
        if root.childNode(withName: "htESGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanelBondMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanelBondMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESGStone(on root: SCNNode) {
        if root.childNode(withName: "htESGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanelBondMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESGSoil(on root: SCNNode) {
        if root.childNode(withName: "htESGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPanelBondMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESGCloth(on root: SCNNode) {
        if root.childNode(withName: "htESGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPanelBondMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESGBase(on root: SCNNode) {
        if root.childNode(withName: "htESGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPanelBondMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESGShadow(on root: SCNNode) {
        if root.childNode(withName: "htESGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPanelBondMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanelBondMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
