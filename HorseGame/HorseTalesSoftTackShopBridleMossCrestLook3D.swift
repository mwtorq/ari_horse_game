import SceneKit
import UIKit

/// Soft HT SoftTackShopBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHANBlooms(on: root)
        addHANStems(on: root)
        addHANLeaves(on: root)
        addHANBees(on: root)
        addHANDew(on: root)
        addHANGrass(on: root)
        addHANButterfly(on: root)
        addHANStone(on: root)
        addHANSoil(on: root)
        addHANCloth(on: root)
        addHANBase(on: root)
        addHANShadow(on: root)
        polishSoftTackShopBridleMossCrestMaterials(on: root)
    }

    private static func addHANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHANStems(on root: SCNNode) {
        if root.childNode(withName: "htHANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHANBees(on root: SCNNode) {
        if root.childNode(withName: "htHANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHANDew(on root: SCNNode) {
        if root.childNode(withName: "htHANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHANGrass(on root: SCNNode) {
        if root.childNode(withName: "htHANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHANStone(on root: SCNNode) {
        if root.childNode(withName: "htHANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHANSoil(on root: SCNNode) {
        if root.childNode(withName: "htHANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHANCloth(on root: SCNNode) {
        if root.childNode(withName: "htHANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHANBase(on root: SCNNode) {
        if root.childNode(withName: "htHANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHANShadow(on root: SCNNode) {
        if root.childNode(withName: "htHANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHANShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
