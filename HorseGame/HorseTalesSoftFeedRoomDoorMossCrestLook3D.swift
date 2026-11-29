import SceneKit
import UIKit

/// Soft HT SoftFeedRoomDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGWBlooms(on: root)
        addHGWStems(on: root)
        addHGWLeaves(on: root)
        addHGWBees(on: root)
        addHGWDew(on: root)
        addHGWGrass(on: root)
        addHGWButterfly(on: root)
        addHGWStone(on: root)
        addHGWSoil(on: root)
        addHGWCloth(on: root)
        addHGWBase(on: root)
        addHGWShadow(on: root)
        polishSoftFeedRoomDoorMossCrestMaterials(on: root)
    }

    private static func addHGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGWStems(on root: SCNNode) {
        if root.childNode(withName: "htHGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGWBees(on root: SCNNode) {
        if root.childNode(withName: "htHGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGWDew(on root: SCNNode) {
        if root.childNode(withName: "htHGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGWStone(on root: SCNNode) {
        if root.childNode(withName: "htHGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGWBase(on root: SCNNode) {
        if root.childNode(withName: "htHGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
