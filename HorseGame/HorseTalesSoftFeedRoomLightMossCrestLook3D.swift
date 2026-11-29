import SceneKit
import UIKit

/// Soft HT SoftFeedRoomLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGUBlooms(on: root)
        addHGUStems(on: root)
        addHGULeaves(on: root)
        addHGUBees(on: root)
        addHGUDew(on: root)
        addHGUGrass(on: root)
        addHGUButterfly(on: root)
        addHGUStone(on: root)
        addHGUSoil(on: root)
        addHGUCloth(on: root)
        addHGUBase(on: root)
        addHGUShadow(on: root)
        polishSoftFeedRoomLightMossCrestMaterials(on: root)
    }

    private static func addHGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGUStems(on root: SCNNode) {
        if root.childNode(withName: "htHGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGUBees(on root: SCNNode) {
        if root.childNode(withName: "htHGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGUDew(on root: SCNNode) {
        if root.childNode(withName: "htHGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGUStone(on root: SCNNode) {
        if root.childNode(withName: "htHGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGUBase(on root: SCNNode) {
        if root.childNode(withName: "htHGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
