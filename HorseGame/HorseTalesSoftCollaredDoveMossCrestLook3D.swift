import SceneKit
import UIKit

/// Soft HT SoftCollaredDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollaredDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMWBlooms(on: root)
        addBMWStems(on: root)
        addBMWLeaves(on: root)
        addBMWBees(on: root)
        addBMWDew(on: root)
        addBMWGrass(on: root)
        addBMWButterfly(on: root)
        addBMWStone(on: root)
        addBMWSoil(on: root)
        addBMWCloth(on: root)
        addBMWBase(on: root)
        addBMWShadow(on: root)
        polishSoftCollaredDoveMossCrestMaterials(on: root)
    }

    private static func addBMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollaredDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMWStems(on root: SCNNode) {
        if root.childNode(withName: "htBMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollaredDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollaredDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMWBees(on root: SCNNode) {
        if root.childNode(withName: "htBMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollaredDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMWDew(on root: SCNNode) {
        if root.childNode(withName: "htBMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollaredDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollaredDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollaredDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMWStone(on root: SCNNode) {
        if root.childNode(withName: "htBMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollaredDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCollaredDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCollaredDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMWBase(on root: SCNNode) {
        if root.childNode(withName: "htBMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCollaredDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCollaredDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollaredDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
