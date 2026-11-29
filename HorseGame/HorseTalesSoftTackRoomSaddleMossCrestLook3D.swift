import SceneKit
import UIKit

/// Soft HT SoftTackRoomSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHWBlooms(on: root)
        addHHWStems(on: root)
        addHHWLeaves(on: root)
        addHHWBees(on: root)
        addHHWDew(on: root)
        addHHWGrass(on: root)
        addHHWButterfly(on: root)
        addHHWStone(on: root)
        addHHWSoil(on: root)
        addHHWCloth(on: root)
        addHHWBase(on: root)
        addHHWShadow(on: root)
        polishSoftTackRoomSaddleMossCrestMaterials(on: root)
    }

    private static func addHHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHWStems(on root: SCNNode) {
        if root.childNode(withName: "htHHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHWBees(on root: SCNNode) {
        if root.childNode(withName: "htHHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHWDew(on root: SCNNode) {
        if root.childNode(withName: "htHHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHWStone(on root: SCNNode) {
        if root.childNode(withName: "htHHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHWBase(on root: SCNNode) {
        if root.childNode(withName: "htHHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
