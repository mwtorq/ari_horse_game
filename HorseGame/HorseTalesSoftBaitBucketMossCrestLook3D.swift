import SceneKit
import UIKit

/// Soft HT SoftBaitBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaitBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmyBlooms(on: root)
        addLmyStems(on: root)
        addLmyLeaves(on: root)
        addLmyBees(on: root)
        addLmyDew(on: root)
        addLmyGrass(on: root)
        addLmyButterfly(on: root)
        addLmyStone(on: root)
        addLmySoil(on: root)
        addLmyCloth(on: root)
        addLmyBase(on: root)
        addLmyShadow(on: root)
        polishSoftBaitBucketMossCrestMaterials(on: root)
    }

    private static func addLmyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaitBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmyStems(on root: SCNNode) {
        if root.childNode(withName: "htLmyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaitBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaitBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmyBees(on root: SCNNode) {
        if root.childNode(withName: "htLmyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaitBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmyDew(on root: SCNNode) {
        if root.childNode(withName: "htLmyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaitBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmyGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaitBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaitBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmyStone(on root: SCNNode) {
        if root.childNode(withName: "htLmyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaitBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmySoil(on root: SCNNode) {
        if root.childNode(withName: "htLmySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaitBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmyCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaitBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmyBase(on root: SCNNode) {
        if root.childNode(withName: "htLmyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaitBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmyShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaitBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaitBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
