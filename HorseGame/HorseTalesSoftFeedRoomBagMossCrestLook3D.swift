import SceneKit
import UIKit

/// Soft HT SoftFeedRoomBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGOBlooms(on: root)
        addHGOStems(on: root)
        addHGOLeaves(on: root)
        addHGOBees(on: root)
        addHGODew(on: root)
        addHGOGrass(on: root)
        addHGOButterfly(on: root)
        addHGOStone(on: root)
        addHGOSoil(on: root)
        addHGOCloth(on: root)
        addHGOBase(on: root)
        addHGOShadow(on: root)
        polishSoftFeedRoomBagMossCrestMaterials(on: root)
    }

    private static func addHGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGOStems(on root: SCNNode) {
        if root.childNode(withName: "htHGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGOBees(on root: SCNNode) {
        if root.childNode(withName: "htHGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGODew(on root: SCNNode) {
        if root.childNode(withName: "htHGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGOStone(on root: SCNNode) {
        if root.childNode(withName: "htHGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGOBase(on root: SCNNode) {
        if root.childNode(withName: "htHGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
