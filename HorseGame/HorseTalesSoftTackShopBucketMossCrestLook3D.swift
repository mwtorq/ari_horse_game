import SceneKit
import UIKit

/// Soft HT SoftTackShopBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBGBlooms(on: root)
        addHBGStems(on: root)
        addHBGLeaves(on: root)
        addHBGBees(on: root)
        addHBGDew(on: root)
        addHBGGrass(on: root)
        addHBGButterfly(on: root)
        addHBGStone(on: root)
        addHBGSoil(on: root)
        addHBGCloth(on: root)
        addHBGBase(on: root)
        addHBGShadow(on: root)
        polishSoftTackShopBucketMossCrestMaterials(on: root)
    }

    private static func addHBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBGStems(on root: SCNNode) {
        if root.childNode(withName: "htHBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBGBees(on root: SCNNode) {
        if root.childNode(withName: "htHBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBGDew(on root: SCNNode) {
        if root.childNode(withName: "htHBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBGStone(on root: SCNNode) {
        if root.childNode(withName: "htHBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBGBase(on root: SCNNode) {
        if root.childNode(withName: "htHBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackShopBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
