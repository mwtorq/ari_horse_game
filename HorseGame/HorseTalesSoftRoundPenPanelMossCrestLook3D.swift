import SceneKit
import UIKit

/// Soft HT SoftRoundPenPanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenPanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXXBlooms(on: root)
        addFXXStems(on: root)
        addFXXLeaves(on: root)
        addFXXBees(on: root)
        addFXXDew(on: root)
        addFXXGrass(on: root)
        addFXXButterfly(on: root)
        addFXXStone(on: root)
        addFXXSoil(on: root)
        addFXXCloth(on: root)
        addFXXBase(on: root)
        addFXXShadow(on: root)
        polishSoftRoundPenPanelMossCrestMaterials(on: root)
    }

    private static func addFXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenPanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXXStems(on root: SCNNode) {
        if root.childNode(withName: "htFXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenPanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenPanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXXBees(on root: SCNNode) {
        if root.childNode(withName: "htFXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenPanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXXDew(on root: SCNNode) {
        if root.childNode(withName: "htFXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenPanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenPanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenPanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXXStone(on root: SCNNode) {
        if root.childNode(withName: "htFXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenPanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenPanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenPanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXXBase(on root: SCNNode) {
        if root.childNode(withName: "htFXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenPanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenPanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenPanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
