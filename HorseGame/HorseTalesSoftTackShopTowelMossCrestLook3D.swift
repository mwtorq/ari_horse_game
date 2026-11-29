import SceneKit
import UIKit

/// Soft HT SoftTackShopTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBHBlooms(on: root)
        addHBHStems(on: root)
        addHBHLeaves(on: root)
        addHBHBees(on: root)
        addHBHDew(on: root)
        addHBHGrass(on: root)
        addHBHButterfly(on: root)
        addHBHStone(on: root)
        addHBHSoil(on: root)
        addHBHCloth(on: root)
        addHBHBase(on: root)
        addHBHShadow(on: root)
        polishSoftTackShopTowelMossCrestMaterials(on: root)
    }

    private static func addHBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBHStems(on root: SCNNode) {
        if root.childNode(withName: "htHBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBHBees(on root: SCNNode) {
        if root.childNode(withName: "htHBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBHDew(on root: SCNNode) {
        if root.childNode(withName: "htHBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBHStone(on root: SCNNode) {
        if root.childNode(withName: "htHBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBHBase(on root: SCNNode) {
        if root.childNode(withName: "htHBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
