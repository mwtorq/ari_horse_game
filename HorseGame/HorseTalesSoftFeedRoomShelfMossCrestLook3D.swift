import SceneKit
import UIKit

/// Soft HT SoftFeedRoomShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGPBlooms(on: root)
        addHGPStems(on: root)
        addHGPLeaves(on: root)
        addHGPBees(on: root)
        addHGPDew(on: root)
        addHGPGrass(on: root)
        addHGPButterfly(on: root)
        addHGPStone(on: root)
        addHGPSoil(on: root)
        addHGPCloth(on: root)
        addHGPBase(on: root)
        addHGPShadow(on: root)
        polishSoftFeedRoomShelfMossCrestMaterials(on: root)
    }

    private static func addHGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGPStems(on root: SCNNode) {
        if root.childNode(withName: "htHGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGPBees(on root: SCNNode) {
        if root.childNode(withName: "htHGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGPDew(on root: SCNNode) {
        if root.childNode(withName: "htHGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGPStone(on root: SCNNode) {
        if root.childNode(withName: "htHGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGPBase(on root: SCNNode) {
        if root.childNode(withName: "htHGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFeedRoomShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
