import SceneKit
import UIKit

/// Soft HT SoftFeedRoomBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHDBlooms(on: root)
        addHHDStems(on: root)
        addHHDLeaves(on: root)
        addHHDBees(on: root)
        addHHDDew(on: root)
        addHHDGrass(on: root)
        addHHDButterfly(on: root)
        addHHDStone(on: root)
        addHHDSoil(on: root)
        addHHDCloth(on: root)
        addHHDBase(on: root)
        addHHDShadow(on: root)
        polishSoftFeedRoomBowlMossCrestMaterials(on: root)
    }

    private static func addHHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHDStems(on root: SCNNode) {
        if root.childNode(withName: "htHHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHDBees(on root: SCNNode) {
        if root.childNode(withName: "htHHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHDDew(on root: SCNNode) {
        if root.childNode(withName: "htHHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHDStone(on root: SCNNode) {
        if root.childNode(withName: "htHHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHDBase(on root: SCNNode) {
        if root.childNode(withName: "htHHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
