import SceneKit
import UIKit

/// Soft HT SoftFeedRoomClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHBBlooms(on: root)
        addHHBStems(on: root)
        addHHBLeaves(on: root)
        addHHBBees(on: root)
        addHHBDew(on: root)
        addHHBGrass(on: root)
        addHHBButterfly(on: root)
        addHHBStone(on: root)
        addHHBSoil(on: root)
        addHHBCloth(on: root)
        addHHBBase(on: root)
        addHHBShadow(on: root)
        polishSoftFeedRoomClockMossCrestMaterials(on: root)
    }

    private static func addHHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHBStems(on root: SCNNode) {
        if root.childNode(withName: "htHHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHBBees(on root: SCNNode) {
        if root.childNode(withName: "htHHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHBDew(on root: SCNNode) {
        if root.childNode(withName: "htHHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHBStone(on root: SCNNode) {
        if root.childNode(withName: "htHHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHBBase(on root: SCNNode) {
        if root.childNode(withName: "htHHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
