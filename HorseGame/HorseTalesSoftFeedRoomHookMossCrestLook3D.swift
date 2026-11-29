import SceneKit
import UIKit

/// Soft HT SoftFeedRoomHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGQBlooms(on: root)
        addHGQStems(on: root)
        addHGQLeaves(on: root)
        addHGQBees(on: root)
        addHGQDew(on: root)
        addHGQGrass(on: root)
        addHGQButterfly(on: root)
        addHGQStone(on: root)
        addHGQSoil(on: root)
        addHGQCloth(on: root)
        addHGQBase(on: root)
        addHGQShadow(on: root)
        polishSoftFeedRoomHookMossCrestMaterials(on: root)
    }

    private static func addHGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGQStems(on root: SCNNode) {
        if root.childNode(withName: "htHGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGQBees(on root: SCNNode) {
        if root.childNode(withName: "htHGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGQDew(on root: SCNNode) {
        if root.childNode(withName: "htHGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGQStone(on root: SCNNode) {
        if root.childNode(withName: "htHGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGQBase(on root: SCNNode) {
        if root.childNode(withName: "htHGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
