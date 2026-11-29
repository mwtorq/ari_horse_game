import SceneKit
import UIKit

/// Soft HT SoftFeedRoomGrainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomGrainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHHBlooms(on: root)
        addHHHStems(on: root)
        addHHHLeaves(on: root)
        addHHHBees(on: root)
        addHHHDew(on: root)
        addHHHGrass(on: root)
        addHHHButterfly(on: root)
        addHHHStone(on: root)
        addHHHSoil(on: root)
        addHHHCloth(on: root)
        addHHHBase(on: root)
        addHHHShadow(on: root)
        polishSoftFeedRoomGrainMossCrestMaterials(on: root)
    }

    private static func addHHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomGrainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHHStems(on root: SCNNode) {
        if root.childNode(withName: "htHHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomGrainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomGrainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHHBees(on root: SCNNode) {
        if root.childNode(withName: "htHHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomGrainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHHDew(on root: SCNNode) {
        if root.childNode(withName: "htHHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomGrainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomGrainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomGrainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHHStone(on root: SCNNode) {
        if root.childNode(withName: "htHHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomGrainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomGrainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomGrainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHHBase(on root: SCNNode) {
        if root.childNode(withName: "htHHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomGrainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomGrainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomGrainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
