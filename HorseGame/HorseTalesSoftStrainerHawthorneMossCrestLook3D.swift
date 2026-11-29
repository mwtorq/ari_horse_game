import SceneKit
import UIKit

/// Soft HT SoftStrainerHawthorneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrainerHawthorneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXWBlooms(on: root)
        addDXWStems(on: root)
        addDXWLeaves(on: root)
        addDXWBees(on: root)
        addDXWDew(on: root)
        addDXWGrass(on: root)
        addDXWButterfly(on: root)
        addDXWStone(on: root)
        addDXWSoil(on: root)
        addDXWCloth(on: root)
        addDXWBase(on: root)
        addDXWShadow(on: root)
        polishSoftStrainerHawthorneMossCrestMaterials(on: root)
    }

    private static func addDXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrainerHawthorneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXWStems(on root: SCNNode) {
        if root.childNode(withName: "htDXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrainerHawthorneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrainerHawthorneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXWBees(on root: SCNNode) {
        if root.childNode(withName: "htDXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrainerHawthorneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXWDew(on root: SCNNode) {
        if root.childNode(withName: "htDXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrainerHawthorneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrainerHawthorneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrainerHawthorneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXWStone(on root: SCNNode) {
        if root.childNode(withName: "htDXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrainerHawthorneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainerHawthorneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainerHawthorneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXWBase(on root: SCNNode) {
        if root.childNode(withName: "htDXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainerHawthorneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainerHawthorneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrainerHawthorneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
