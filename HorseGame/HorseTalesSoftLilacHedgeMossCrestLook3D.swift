import SceneKit
import UIKit

/// Soft HT SoftLilacHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLilacHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANWBlooms(on: root)
        addANWStems(on: root)
        addANWLeaves(on: root)
        addANWBees(on: root)
        addANWDew(on: root)
        addANWGrass(on: root)
        addANWButterfly(on: root)
        addANWStone(on: root)
        addANWSoil(on: root)
        addANWCloth(on: root)
        addANWBase(on: root)
        addANWShadow(on: root)
        polishSoftLilacHedgeMossCrestMaterials(on: root)
    }

    private static func addANWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLilacHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANWStems(on root: SCNNode) {
        if root.childNode(withName: "htANWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLilacHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLilacHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANWBees(on root: SCNNode) {
        if root.childNode(withName: "htANWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLilacHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANWDew(on root: SCNNode) {
        if root.childNode(withName: "htANWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLilacHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANWGrass(on root: SCNNode) {
        if root.childNode(withName: "htANWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLilacHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLilacHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANWStone(on root: SCNNode) {
        if root.childNode(withName: "htANWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLilacHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANWSoil(on root: SCNNode) {
        if root.childNode(withName: "htANWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLilacHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANWCloth(on root: SCNNode) {
        if root.childNode(withName: "htANWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLilacHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANWBase(on root: SCNNode) {
        if root.childNode(withName: "htANWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLilacHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANWShadow(on root: SCNNode) {
        if root.childNode(withName: "htANWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLilacHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLilacHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
