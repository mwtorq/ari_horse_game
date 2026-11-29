import SceneKit
import UIKit

/// Soft HT SoftFeedRoomFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGVBlooms(on: root)
        addHGVStems(on: root)
        addHGVLeaves(on: root)
        addHGVBees(on: root)
        addHGVDew(on: root)
        addHGVGrass(on: root)
        addHGVButterfly(on: root)
        addHGVStone(on: root)
        addHGVSoil(on: root)
        addHGVCloth(on: root)
        addHGVBase(on: root)
        addHGVShadow(on: root)
        polishSoftFeedRoomFanMossCrestMaterials(on: root)
    }

    private static func addHGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGVStems(on root: SCNNode) {
        if root.childNode(withName: "htHGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGVBees(on root: SCNNode) {
        if root.childNode(withName: "htHGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGVDew(on root: SCNNode) {
        if root.childNode(withName: "htHGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGVStone(on root: SCNNode) {
        if root.childNode(withName: "htHGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGVBase(on root: SCNNode) {
        if root.childNode(withName: "htHGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
