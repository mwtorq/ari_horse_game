import SceneKit
import UIKit

/// Soft HT SoftFeedRoomPailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomPailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGNBlooms(on: root)
        addHGNStems(on: root)
        addHGNLeaves(on: root)
        addHGNBees(on: root)
        addHGNDew(on: root)
        addHGNGrass(on: root)
        addHGNButterfly(on: root)
        addHGNStone(on: root)
        addHGNSoil(on: root)
        addHGNCloth(on: root)
        addHGNBase(on: root)
        addHGNShadow(on: root)
        polishSoftFeedRoomPailMossCrestMaterials(on: root)
    }

    private static func addHGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomPailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGNStems(on root: SCNNode) {
        if root.childNode(withName: "htHGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomPailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomPailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGNBees(on root: SCNNode) {
        if root.childNode(withName: "htHGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomPailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGNDew(on root: SCNNode) {
        if root.childNode(withName: "htHGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomPailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomPailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomPailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGNStone(on root: SCNNode) {
        if root.childNode(withName: "htHGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomPailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomPailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomPailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGNBase(on root: SCNNode) {
        if root.childNode(withName: "htHGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomPailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomPailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomPailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
