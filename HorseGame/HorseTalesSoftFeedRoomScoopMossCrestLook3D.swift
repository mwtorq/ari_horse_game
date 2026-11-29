import SceneKit
import UIKit

/// Soft HT SoftFeedRoomScoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomScoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGJBlooms(on: root)
        addHGJStems(on: root)
        addHGJLeaves(on: root)
        addHGJBees(on: root)
        addHGJDew(on: root)
        addHGJGrass(on: root)
        addHGJButterfly(on: root)
        addHGJStone(on: root)
        addHGJSoil(on: root)
        addHGJCloth(on: root)
        addHGJBase(on: root)
        addHGJShadow(on: root)
        polishSoftFeedRoomScoopMossCrestMaterials(on: root)
    }

    private static func addHGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomScoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGJStems(on root: SCNNode) {
        if root.childNode(withName: "htHGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomScoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomScoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGJBees(on root: SCNNode) {
        if root.childNode(withName: "htHGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomScoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGJDew(on root: SCNNode) {
        if root.childNode(withName: "htHGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomScoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomScoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomScoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGJStone(on root: SCNNode) {
        if root.childNode(withName: "htHGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomScoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomScoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomScoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGJBase(on root: SCNNode) {
        if root.childNode(withName: "htHGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomScoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomScoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomScoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
