import SceneKit
import UIKit

/// Soft HT SoftTackShopBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAHBlooms(on: root)
        addHAHStems(on: root)
        addHAHLeaves(on: root)
        addHAHBees(on: root)
        addHAHDew(on: root)
        addHAHGrass(on: root)
        addHAHButterfly(on: root)
        addHAHStone(on: root)
        addHAHSoil(on: root)
        addHAHCloth(on: root)
        addHAHBase(on: root)
        addHAHShadow(on: root)
        polishSoftTackShopBinMossCrestMaterials(on: root)
    }

    private static func addHAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAHStems(on root: SCNNode) {
        if root.childNode(withName: "htHAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAHBees(on root: SCNNode) {
        if root.childNode(withName: "htHAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAHDew(on root: SCNNode) {
        if root.childNode(withName: "htHAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAHStone(on root: SCNNode) {
        if root.childNode(withName: "htHAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAHBase(on root: SCNNode) {
        if root.childNode(withName: "htHAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
