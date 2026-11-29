import SceneKit
import UIKit

/// Soft HT SoftFeedRoomSaltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomSaltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHKBlooms(on: root)
        addHHKStems(on: root)
        addHHKLeaves(on: root)
        addHHKBees(on: root)
        addHHKDew(on: root)
        addHHKGrass(on: root)
        addHHKButterfly(on: root)
        addHHKStone(on: root)
        addHHKSoil(on: root)
        addHHKCloth(on: root)
        addHHKBase(on: root)
        addHHKShadow(on: root)
        polishSoftFeedRoomSaltMossCrestMaterials(on: root)
    }

    private static func addHHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomSaltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHKStems(on root: SCNNode) {
        if root.childNode(withName: "htHHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomSaltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomSaltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHKBees(on root: SCNNode) {
        if root.childNode(withName: "htHHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomSaltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHKDew(on root: SCNNode) {
        if root.childNode(withName: "htHHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomSaltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomSaltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomSaltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHKStone(on root: SCNNode) {
        if root.childNode(withName: "htHHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomSaltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSaltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSaltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHKBase(on root: SCNNode) {
        if root.childNode(withName: "htHHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSaltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSaltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomSaltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
