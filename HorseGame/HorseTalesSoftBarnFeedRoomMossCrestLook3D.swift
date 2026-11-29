import SceneKit
import UIKit

/// Soft HT SoftBarnFeedRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFeedRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOZBlooms(on: root)
        addGOZStems(on: root)
        addGOZLeaves(on: root)
        addGOZBees(on: root)
        addGOZDew(on: root)
        addGOZGrass(on: root)
        addGOZButterfly(on: root)
        addGOZStone(on: root)
        addGOZSoil(on: root)
        addGOZCloth(on: root)
        addGOZBase(on: root)
        addGOZShadow(on: root)
        polishSoftBarnFeedRoomMossCrestMaterials(on: root)
    }

    private static func addGOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFeedRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOZStems(on root: SCNNode) {
        if root.childNode(withName: "htGOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFeedRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFeedRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOZBees(on root: SCNNode) {
        if root.childNode(withName: "htGOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFeedRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOZDew(on root: SCNNode) {
        if root.childNode(withName: "htGOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFeedRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFeedRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFeedRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOZStone(on root: SCNNode) {
        if root.childNode(withName: "htGOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFeedRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnFeedRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnFeedRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOZBase(on root: SCNNode) {
        if root.childNode(withName: "htGOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnFeedRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnFeedRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFeedRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
