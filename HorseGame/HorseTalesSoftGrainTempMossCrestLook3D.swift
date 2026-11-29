import SceneKit
import UIKit

/// Soft HT SoftGrainTempMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainTempMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUIBlooms(on: root)
        addGUIStems(on: root)
        addGUILeaves(on: root)
        addGUIBees(on: root)
        addGUIDew(on: root)
        addGUIGrass(on: root)
        addGUIButterfly(on: root)
        addGUIStone(on: root)
        addGUISoil(on: root)
        addGUICloth(on: root)
        addGUIBase(on: root)
        addGUIShadow(on: root)
        polishSoftGrainTempMossCrestMaterials(on: root)
    }

    private static func addGUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainTempMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUIStems(on root: SCNNode) {
        if root.childNode(withName: "htGUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainTempMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainTempMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUIBees(on root: SCNNode) {
        if root.childNode(withName: "htGUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainTempMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUIDew(on root: SCNNode) {
        if root.childNode(withName: "htGUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainTempMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainTempMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainTempMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUIStone(on root: SCNNode) {
        if root.childNode(withName: "htGUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainTempMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUISoil(on root: SCNNode) {
        if root.childNode(withName: "htGUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainTempMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUICloth(on root: SCNNode) {
        if root.childNode(withName: "htGUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainTempMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUIBase(on root: SCNNode) {
        if root.childNode(withName: "htGUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainTempMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainTempMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainTempMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
