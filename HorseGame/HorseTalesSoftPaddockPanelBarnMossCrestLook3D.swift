import SceneKit
import UIKit

/// Soft HT SoftPaddockPanelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockPanelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXWBlooms(on: root)
        addFXWStems(on: root)
        addFXWLeaves(on: root)
        addFXWBees(on: root)
        addFXWDew(on: root)
        addFXWGrass(on: root)
        addFXWButterfly(on: root)
        addFXWStone(on: root)
        addFXWSoil(on: root)
        addFXWCloth(on: root)
        addFXWBase(on: root)
        addFXWShadow(on: root)
        polishSoftPaddockPanelBarnMossCrestMaterials(on: root)
    }

    private static func addFXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockPanelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXWStems(on root: SCNNode) {
        if root.childNode(withName: "htFXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockPanelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockPanelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXWBees(on root: SCNNode) {
        if root.childNode(withName: "htFXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockPanelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXWDew(on root: SCNNode) {
        if root.childNode(withName: "htFXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockPanelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockPanelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockPanelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXWStone(on root: SCNNode) {
        if root.childNode(withName: "htFXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockPanelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaddockPanelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaddockPanelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXWBase(on root: SCNNode) {
        if root.childNode(withName: "htFXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaddockPanelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaddockPanelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockPanelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
