import SceneKit
import UIKit

/// Soft HT SoftFeedRoomTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGZBlooms(on: root)
        addHGZStems(on: root)
        addHGZLeaves(on: root)
        addHGZBees(on: root)
        addHGZDew(on: root)
        addHGZGrass(on: root)
        addHGZButterfly(on: root)
        addHGZStone(on: root)
        addHGZSoil(on: root)
        addHGZCloth(on: root)
        addHGZBase(on: root)
        addHGZShadow(on: root)
        polishSoftFeedRoomTrapMossCrestMaterials(on: root)
    }

    private static func addHGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGZStems(on root: SCNNode) {
        if root.childNode(withName: "htHGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGZBees(on root: SCNNode) {
        if root.childNode(withName: "htHGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGZDew(on root: SCNNode) {
        if root.childNode(withName: "htHGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGZStone(on root: SCNNode) {
        if root.childNode(withName: "htHGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGZBase(on root: SCNNode) {
        if root.childNode(withName: "htHGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
