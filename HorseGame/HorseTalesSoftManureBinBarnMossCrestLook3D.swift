import SceneKit
import UIKit

/// Soft HT SoftManureBinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureBinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXWBlooms(on: root)
        addGXWStems(on: root)
        addGXWLeaves(on: root)
        addGXWBees(on: root)
        addGXWDew(on: root)
        addGXWGrass(on: root)
        addGXWButterfly(on: root)
        addGXWStone(on: root)
        addGXWSoil(on: root)
        addGXWCloth(on: root)
        addGXWBase(on: root)
        addGXWShadow(on: root)
        polishSoftManureBinBarnMossCrestMaterials(on: root)
    }

    private static func addGXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureBinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXWStems(on root: SCNNode) {
        if root.childNode(withName: "htGXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureBinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureBinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXWBees(on root: SCNNode) {
        if root.childNode(withName: "htGXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureBinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXWDew(on root: SCNNode) {
        if root.childNode(withName: "htGXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureBinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureBinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureBinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXWStone(on root: SCNNode) {
        if root.childNode(withName: "htGXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureBinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureBinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureBinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXWBase(on root: SCNNode) {
        if root.childNode(withName: "htGXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureBinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureBinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureBinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
