import SceneKit
import UIKit

/// Soft HT SoftFeedRoomSupplementMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomSupplementMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHNBlooms(on: root)
        addHHNStems(on: root)
        addHHNLeaves(on: root)
        addHHNBees(on: root)
        addHHNDew(on: root)
        addHHNGrass(on: root)
        addHHNButterfly(on: root)
        addHHNStone(on: root)
        addHHNSoil(on: root)
        addHHNCloth(on: root)
        addHHNBase(on: root)
        addHHNShadow(on: root)
        polishSoftFeedRoomSupplementMossCrestMaterials(on: root)
    }

    private static func addHHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomSupplementMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHNStems(on root: SCNNode) {
        if root.childNode(withName: "htHHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomSupplementMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomSupplementMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHNBees(on root: SCNNode) {
        if root.childNode(withName: "htHHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomSupplementMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHNDew(on root: SCNNode) {
        if root.childNode(withName: "htHHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomSupplementMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomSupplementMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomSupplementMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHNStone(on root: SCNNode) {
        if root.childNode(withName: "htHHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomSupplementMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomSupplementMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomSupplementMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHNBase(on root: SCNNode) {
        if root.childNode(withName: "htHHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomSupplementMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomSupplementMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomSupplementMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
