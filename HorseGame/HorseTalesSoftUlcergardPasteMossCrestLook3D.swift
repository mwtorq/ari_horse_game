import SceneKit
import UIKit

/// Soft HT SoftUlcergardPasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUlcergardPasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEBBlooms(on: root)
        addFEBStems(on: root)
        addFEBLeaves(on: root)
        addFEBBees(on: root)
        addFEBDew(on: root)
        addFEBGrass(on: root)
        addFEBButterfly(on: root)
        addFEBStone(on: root)
        addFEBSoil(on: root)
        addFEBCloth(on: root)
        addFEBBase(on: root)
        addFEBShadow(on: root)
        polishSoftUlcergardPasteMossCrestMaterials(on: root)
    }

    private static func addFEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softUlcergardPasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEBStems(on root: SCNNode) {
        if root.childNode(withName: "htFEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softUlcergardPasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softUlcergardPasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEBBees(on root: SCNNode) {
        if root.childNode(withName: "htFEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softUlcergardPasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEBDew(on root: SCNNode) {
        if root.childNode(withName: "htFEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softUlcergardPasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softUlcergardPasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softUlcergardPasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEBStone(on root: SCNNode) {
        if root.childNode(withName: "htFEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softUlcergardPasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUlcergardPasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUlcergardPasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEBBase(on root: SCNNode) {
        if root.childNode(withName: "htFEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUlcergardPasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUlcergardPasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUlcergardPasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
