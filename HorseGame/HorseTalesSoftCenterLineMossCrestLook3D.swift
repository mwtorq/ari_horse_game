import SceneKit
import UIKit

/// Soft HT SoftCenterLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZWBlooms(on: root)
        addAZWStems(on: root)
        addAZWLeaves(on: root)
        addAZWBees(on: root)
        addAZWDew(on: root)
        addAZWGrass(on: root)
        addAZWButterfly(on: root)
        addAZWStone(on: root)
        addAZWSoil(on: root)
        addAZWCloth(on: root)
        addAZWBase(on: root)
        addAZWShadow(on: root)
        polishSoftCenterLineMossCrestMaterials(on: root)
    }

    private static func addAZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZWStems(on root: SCNNode) {
        if root.childNode(withName: "htAZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZWBees(on root: SCNNode) {
        if root.childNode(withName: "htAZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZWDew(on root: SCNNode) {
        if root.childNode(withName: "htAZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZWStone(on root: SCNNode) {
        if root.childNode(withName: "htAZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCenterLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCenterLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZWBase(on root: SCNNode) {
        if root.childNode(withName: "htAZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCenterLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCenterLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
