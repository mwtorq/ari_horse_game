import SceneKit
import UIKit

/// Soft HT SoftTackRoomBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHXBlooms(on: root)
        addHHXStems(on: root)
        addHHXLeaves(on: root)
        addHHXBees(on: root)
        addHHXDew(on: root)
        addHHXGrass(on: root)
        addHHXButterfly(on: root)
        addHHXStone(on: root)
        addHHXSoil(on: root)
        addHHXCloth(on: root)
        addHHXBase(on: root)
        addHHXShadow(on: root)
        polishSoftTackRoomBridleMossCrestMaterials(on: root)
    }

    private static func addHHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHXStems(on root: SCNNode) {
        if root.childNode(withName: "htHHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHXBees(on root: SCNNode) {
        if root.childNode(withName: "htHHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHXDew(on root: SCNNode) {
        if root.childNode(withName: "htHHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHXStone(on root: SCNNode) {
        if root.childNode(withName: "htHHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHXBase(on root: SCNNode) {
        if root.childNode(withName: "htHHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
