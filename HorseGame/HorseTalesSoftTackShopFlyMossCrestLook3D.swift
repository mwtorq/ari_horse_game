import SceneKit
import UIKit

/// Soft HT SoftTackShopFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAWBlooms(on: root)
        addHAWStems(on: root)
        addHAWLeaves(on: root)
        addHAWBees(on: root)
        addHAWDew(on: root)
        addHAWGrass(on: root)
        addHAWButterfly(on: root)
        addHAWStone(on: root)
        addHAWSoil(on: root)
        addHAWCloth(on: root)
        addHAWBase(on: root)
        addHAWShadow(on: root)
        polishSoftTackShopFlyMossCrestMaterials(on: root)
    }

    private static func addHAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAWStems(on root: SCNNode) {
        if root.childNode(withName: "htHAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAWBees(on root: SCNNode) {
        if root.childNode(withName: "htHAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAWDew(on root: SCNNode) {
        if root.childNode(withName: "htHAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAWStone(on root: SCNNode) {
        if root.childNode(withName: "htHAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAWBase(on root: SCNNode) {
        if root.childNode(withName: "htHAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
