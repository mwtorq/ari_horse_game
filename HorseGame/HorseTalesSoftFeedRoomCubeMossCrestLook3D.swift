import SceneKit
import UIKit

/// Soft HT SoftFeedRoomCubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomCubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHFBlooms(on: root)
        addHHFStems(on: root)
        addHHFLeaves(on: root)
        addHHFBees(on: root)
        addHHFDew(on: root)
        addHHFGrass(on: root)
        addHHFButterfly(on: root)
        addHHFStone(on: root)
        addHHFSoil(on: root)
        addHHFCloth(on: root)
        addHHFBase(on: root)
        addHHFShadow(on: root)
        polishSoftFeedRoomCubeMossCrestMaterials(on: root)
    }

    private static func addHHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomCubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHFStems(on root: SCNNode) {
        if root.childNode(withName: "htHHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomCubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomCubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHFBees(on root: SCNNode) {
        if root.childNode(withName: "htHHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomCubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHFDew(on root: SCNNode) {
        if root.childNode(withName: "htHHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomCubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomCubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomCubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHFStone(on root: SCNNode) {
        if root.childNode(withName: "htHHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomCubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomCubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomCubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHFBase(on root: SCNNode) {
        if root.childNode(withName: "htHHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomCubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomCubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomCubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
