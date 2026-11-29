import SceneKit
import UIKit

/// Soft HT SoftTackShopCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBBBlooms(on: root)
        addHBBStems(on: root)
        addHBBLeaves(on: root)
        addHBBBees(on: root)
        addHBBDew(on: root)
        addHBBGrass(on: root)
        addHBBButterfly(on: root)
        addHBBStone(on: root)
        addHBBSoil(on: root)
        addHBBCloth(on: root)
        addHBBBase(on: root)
        addHBBShadow(on: root)
        polishSoftTackShopCombMossCrestMaterials(on: root)
    }

    private static func addHBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBBStems(on root: SCNNode) {
        if root.childNode(withName: "htHBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBBBees(on root: SCNNode) {
        if root.childNode(withName: "htHBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBBDew(on root: SCNNode) {
        if root.childNode(withName: "htHBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBBStone(on root: SCNNode) {
        if root.childNode(withName: "htHBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBBBase(on root: SCNNode) {
        if root.childNode(withName: "htHBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackShopCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
