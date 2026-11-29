import SceneKit
import UIKit

/// Soft HT SoftFeedRoomLidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomLidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGMBlooms(on: root)
        addHGMStems(on: root)
        addHGMLeaves(on: root)
        addHGMBees(on: root)
        addHGMDew(on: root)
        addHGMGrass(on: root)
        addHGMButterfly(on: root)
        addHGMStone(on: root)
        addHGMSoil(on: root)
        addHGMCloth(on: root)
        addHGMBase(on: root)
        addHGMShadow(on: root)
        polishSoftFeedRoomLidMossCrestMaterials(on: root)
    }

    private static func addHGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomLidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGMStems(on root: SCNNode) {
        if root.childNode(withName: "htHGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomLidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomLidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGMBees(on root: SCNNode) {
        if root.childNode(withName: "htHGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomLidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGMDew(on root: SCNNode) {
        if root.childNode(withName: "htHGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomLidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomLidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomLidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGMStone(on root: SCNNode) {
        if root.childNode(withName: "htHGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomLidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomLidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomLidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGMBase(on root: SCNNode) {
        if root.childNode(withName: "htHGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomLidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomLidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomLidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
