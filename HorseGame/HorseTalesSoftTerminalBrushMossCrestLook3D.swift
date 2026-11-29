import SceneKit
import UIKit

/// Soft HT SoftTerminalBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTerminalBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDMBlooms(on: root)
        addEDMStems(on: root)
        addEDMLeaves(on: root)
        addEDMBees(on: root)
        addEDMDew(on: root)
        addEDMGrass(on: root)
        addEDMButterfly(on: root)
        addEDMStone(on: root)
        addEDMSoil(on: root)
        addEDMCloth(on: root)
        addEDMBase(on: root)
        addEDMShadow(on: root)
        polishSoftTerminalBrushMossCrestMaterials(on: root)
    }

    private static func addEDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTerminalBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDMStems(on root: SCNNode) {
        if root.childNode(withName: "htEDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTerminalBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTerminalBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDMBees(on root: SCNNode) {
        if root.childNode(withName: "htEDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTerminalBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDMDew(on root: SCNNode) {
        if root.childNode(withName: "htEDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTerminalBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTerminalBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTerminalBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDMStone(on root: SCNNode) {
        if root.childNode(withName: "htEDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTerminalBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerminalBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerminalBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDMBase(on root: SCNNode) {
        if root.childNode(withName: "htEDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerminalBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerminalBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTerminalBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
