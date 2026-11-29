import SceneKit
import UIKit

/// Soft HT SoftFeedRoomOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHJBlooms(on: root)
        addHHJStems(on: root)
        addHHJLeaves(on: root)
        addHHJBees(on: root)
        addHHJDew(on: root)
        addHHJGrass(on: root)
        addHHJButterfly(on: root)
        addHHJStone(on: root)
        addHHJSoil(on: root)
        addHHJCloth(on: root)
        addHHJBase(on: root)
        addHHJShadow(on: root)
        polishSoftFeedRoomOilMossCrestMaterials(on: root)
    }

    private static func addHHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHJStems(on root: SCNNode) {
        if root.childNode(withName: "htHHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHJBees(on root: SCNNode) {
        if root.childNode(withName: "htHHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHJDew(on root: SCNNode) {
        if root.childNode(withName: "htHHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHJStone(on root: SCNNode) {
        if root.childNode(withName: "htHHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHJBase(on root: SCNNode) {
        if root.childNode(withName: "htHHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
