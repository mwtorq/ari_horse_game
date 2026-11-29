import SceneKit
import UIKit

/// Soft HT SoftFeedRoomCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGRBlooms(on: root)
        addHGRStems(on: root)
        addHGRLeaves(on: root)
        addHGRBees(on: root)
        addHGRDew(on: root)
        addHGRGrass(on: root)
        addHGRButterfly(on: root)
        addHGRStone(on: root)
        addHGRSoil(on: root)
        addHGRCloth(on: root)
        addHGRBase(on: root)
        addHGRShadow(on: root)
        polishSoftFeedRoomCartMossCrestMaterials(on: root)
    }

    private static func addHGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGRStems(on root: SCNNode) {
        if root.childNode(withName: "htHGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGRBees(on root: SCNNode) {
        if root.childNode(withName: "htHGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGRDew(on root: SCNNode) {
        if root.childNode(withName: "htHGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGRStone(on root: SCNNode) {
        if root.childNode(withName: "htHGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGRBase(on root: SCNNode) {
        if root.childNode(withName: "htHGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
