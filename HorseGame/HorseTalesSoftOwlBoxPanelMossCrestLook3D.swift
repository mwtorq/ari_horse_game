import SceneKit
import UIKit

/// Soft HT SoftOwlBoxPanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlBoxPanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRWBlooms(on: root)
        addDRWStems(on: root)
        addDRWLeaves(on: root)
        addDRWBees(on: root)
        addDRWDew(on: root)
        addDRWGrass(on: root)
        addDRWButterfly(on: root)
        addDRWStone(on: root)
        addDRWSoil(on: root)
        addDRWCloth(on: root)
        addDRWBase(on: root)
        addDRWShadow(on: root)
        polishSoftOwlBoxPanelMossCrestMaterials(on: root)
    }

    private static func addDRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlBoxPanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRWStems(on root: SCNNode) {
        if root.childNode(withName: "htDRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlBoxPanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlBoxPanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRWBees(on root: SCNNode) {
        if root.childNode(withName: "htDRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlBoxPanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRWDew(on root: SCNNode) {
        if root.childNode(withName: "htDRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlBoxPanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlBoxPanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlBoxPanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRWStone(on root: SCNNode) {
        if root.childNode(withName: "htDRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlBoxPanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlBoxPanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlBoxPanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRWBase(on root: SCNNode) {
        if root.childNode(withName: "htDRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlBoxPanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlBoxPanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlBoxPanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
