import SceneKit
import UIKit

/// Soft HT SoftCrocClogBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrocClogBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGHBlooms(on: root)
        addGGHStems(on: root)
        addGGHLeaves(on: root)
        addGGHBees(on: root)
        addGGHDew(on: root)
        addGGHGrass(on: root)
        addGGHButterfly(on: root)
        addGGHStone(on: root)
        addGGHSoil(on: root)
        addGGHCloth(on: root)
        addGGHBase(on: root)
        addGGHShadow(on: root)
        polishSoftCrocClogBarnMossCrestMaterials(on: root)
    }

    private static func addGGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrocClogBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGHStems(on root: SCNNode) {
        if root.childNode(withName: "htGGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrocClogBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrocClogBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGHBees(on root: SCNNode) {
        if root.childNode(withName: "htGGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrocClogBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGHDew(on root: SCNNode) {
        if root.childNode(withName: "htGGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrocClogBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrocClogBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrocClogBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGHStone(on root: SCNNode) {
        if root.childNode(withName: "htGGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrocClogBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrocClogBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrocClogBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGHBase(on root: SCNNode) {
        if root.childNode(withName: "htGGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrocClogBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrocClogBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrocClogBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
