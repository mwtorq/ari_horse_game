import SceneKit
import UIKit

/// Soft HT SoftFlowerBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowerBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOtjBlooms(on: root)
        addOtjStems(on: root)
        addOtjLeaves(on: root)
        addOtjBees(on: root)
        addOtjDew(on: root)
        addOtjGrass(on: root)
        addOtjButterfly(on: root)
        addOtjStone(on: root)
        addOtjSoil(on: root)
        addOtjCloth(on: root)
        addOtjBase(on: root)
        addOtjShadow(on: root)
        polishSoftFlowerBucketMossCrestMaterials(on: root)
    }

    private static func addOtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowerBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtjStems(on root: SCNNode) {
        if root.childNode(withName: "htOtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowerBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowerBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOtjBees(on root: SCNNode) {
        if root.childNode(withName: "htOtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowerBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtjDew(on root: SCNNode) {
        if root.childNode(withName: "htOtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowerBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htOtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowerBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowerBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtjStone(on root: SCNNode) {
        if root.childNode(withName: "htOtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowerBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htOtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htOtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtjBase(on root: SCNNode) {
        if root.childNode(withName: "htOtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htOtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowerBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
