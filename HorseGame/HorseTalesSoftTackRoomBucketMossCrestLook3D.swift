import SceneKit
import UIKit

/// Soft HT SoftTackRoomBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIQBlooms(on: root)
        addHIQStems(on: root)
        addHIQLeaves(on: root)
        addHIQBees(on: root)
        addHIQDew(on: root)
        addHIQGrass(on: root)
        addHIQButterfly(on: root)
        addHIQStone(on: root)
        addHIQSoil(on: root)
        addHIQCloth(on: root)
        addHIQBase(on: root)
        addHIQShadow(on: root)
        polishSoftTackRoomBucketMossCrestMaterials(on: root)
    }

    private static func addHIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIQStems(on root: SCNNode) {
        if root.childNode(withName: "htHIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIQBees(on root: SCNNode) {
        if root.childNode(withName: "htHIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIQDew(on root: SCNNode) {
        if root.childNode(withName: "htHIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIQStone(on root: SCNNode) {
        if root.childNode(withName: "htHIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIQBase(on root: SCNNode) {
        if root.childNode(withName: "htHIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
