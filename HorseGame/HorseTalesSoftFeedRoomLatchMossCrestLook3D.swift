import SceneKit
import UIKit

/// Soft HT SoftFeedRoomLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGXBlooms(on: root)
        addHGXStems(on: root)
        addHGXLeaves(on: root)
        addHGXBees(on: root)
        addHGXDew(on: root)
        addHGXGrass(on: root)
        addHGXButterfly(on: root)
        addHGXStone(on: root)
        addHGXSoil(on: root)
        addHGXCloth(on: root)
        addHGXBase(on: root)
        addHGXShadow(on: root)
        polishSoftFeedRoomLatchMossCrestMaterials(on: root)
    }

    private static func addHGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGXStems(on root: SCNNode) {
        if root.childNode(withName: "htHGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGXBees(on root: SCNNode) {
        if root.childNode(withName: "htHGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGXDew(on root: SCNNode) {
        if root.childNode(withName: "htHGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGXStone(on root: SCNNode) {
        if root.childNode(withName: "htHGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGXBase(on root: SCNNode) {
        if root.childNode(withName: "htHGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedRoomLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
