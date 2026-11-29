import SceneKit
import UIKit

/// Soft HT SoftFeedRoomMineralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomMineralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHLBlooms(on: root)
        addHHLStems(on: root)
        addHHLLeaves(on: root)
        addHHLBees(on: root)
        addHHLDew(on: root)
        addHHLGrass(on: root)
        addHHLButterfly(on: root)
        addHHLStone(on: root)
        addHHLSoil(on: root)
        addHHLCloth(on: root)
        addHHLBase(on: root)
        addHHLShadow(on: root)
        polishSoftFeedRoomMineralMossCrestMaterials(on: root)
    }

    private static func addHHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomMineralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHLStems(on root: SCNNode) {
        if root.childNode(withName: "htHHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomMineralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomMineralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHLBees(on root: SCNNode) {
        if root.childNode(withName: "htHHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomMineralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHLDew(on root: SCNNode) {
        if root.childNode(withName: "htHHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomMineralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomMineralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomMineralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHLStone(on root: SCNNode) {
        if root.childNode(withName: "htHHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomMineralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomMineralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomMineralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHLBase(on root: SCNNode) {
        if root.childNode(withName: "htHHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomMineralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFeedRoomMineralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomMineralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
