import SceneKit
import UIKit

/// Soft HT SoftTackRoomSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIPBlooms(on: root)
        addHIPStems(on: root)
        addHIPLeaves(on: root)
        addHIPBees(on: root)
        addHIPDew(on: root)
        addHIPGrass(on: root)
        addHIPButterfly(on: root)
        addHIPStone(on: root)
        addHIPSoil(on: root)
        addHIPCloth(on: root)
        addHIPBase(on: root)
        addHIPShadow(on: root)
        polishSoftTackRoomSpongeMossCrestMaterials(on: root)
    }

    private static func addHIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIPStems(on root: SCNNode) {
        if root.childNode(withName: "htHIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIPBees(on root: SCNNode) {
        if root.childNode(withName: "htHIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIPDew(on root: SCNNode) {
        if root.childNode(withName: "htHIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIPStone(on root: SCNNode) {
        if root.childNode(withName: "htHIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIPBase(on root: SCNNode) {
        if root.childNode(withName: "htHIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
