import SceneKit
import UIKit

/// Soft HT SoftDryBreezeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryBreezeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSatBlooms(on: root)
        addSatStems(on: root)
        addSatLeaves(on: root)
        addSatBees(on: root)
        addSatDew(on: root)
        addSatGrass(on: root)
        addSatButterfly(on: root)
        addSatStone(on: root)
        addSatSoil(on: root)
        addSatCloth(on: root)
        addSatBase(on: root)
        addSatShadow(on: root)
        polishSoftDryBreezeMossCrestMaterials(on: root)
    }

    private static func addSatBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSatBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryBreezeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSatStems(on root: SCNNode) {
        if root.childNode(withName: "htSatStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryBreezeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSatLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSatLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryBreezeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSatBees(on root: SCNNode) {
        if root.childNode(withName: "htSatBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryBreezeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSatDew(on root: SCNNode) {
        if root.childNode(withName: "htSatDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryBreezeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSatGrass(on root: SCNNode) {
        if root.childNode(withName: "htSatGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryBreezeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSatButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSatButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryBreezeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSatStone(on root: SCNNode) {
        if root.childNode(withName: "htSatStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryBreezeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSatSoil(on root: SCNNode) {
        if root.childNode(withName: "htSatSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryBreezeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSatCloth(on root: SCNNode) {
        if root.childNode(withName: "htSatCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryBreezeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSatBase(on root: SCNNode) {
        if root.childNode(withName: "htSatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryBreezeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSatShadow(on root: SCNNode) {
        if root.childNode(withName: "htSatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSatShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryBreezeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryBreezeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
