import SceneKit
import UIKit

/// Soft HT AntHill accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAntHillLook3D {

    static func applyAll(on root: SCNNode) {
        addAthBlooms(on: root)
        addAthStems(on: root)
        addAthLeaves(on: root)
        addAthBees(on: root)
        addAthDew(on: root)
        addAthGrass(on: root)
        addAthButterfly(on: root)
        addAthStone(on: root)
        addAthSoil(on: root)
        addAthCloth(on: root)
        addAthBase(on: root)
        addAthShadow(on: root)
        polishAntHillMaterials(on: root)
    }

    private static func addAthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.antHillBloom(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i % 4) * 0.12, 0.08, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAthStems(on root: SCNNode) {
        if root.childNode(withName: "htAthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.antHillStem(index: i)
            st.position = SCNVector3(p.x + -0.2 + Float(i % 4) * 0.12, 0.04, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.antHillLeaf(index: i)
            l.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.11, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAthBees(on root: SCNNode) {
        if root.childNode(withName: "htAthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.antHillBee(index: i)
            b.position = SCNVector3(p.x + -0.1 + Float(i) * 0.12, 0.14, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAthDew(on root: SCNNode) {
        if root.childNode(withName: "htAthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.antHillDew(index: i)
            d.position = SCNVector3(p.x + -0.15000000000000002 + Float(i) * 0.08, 0.05, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAthGrass(on root: SCNNode) {
        if root.childNode(withName: "htAthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.antHillGrass(index: i)
            g.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.1, 0.1, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.antHillButterfly(index: i)
            b.position = SCNVector3(p.x + -0.05000000000000002 + Float(i) * 0.2, 0.2, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAthStone(on root: SCNNode) {
        if root.childNode(withName: "htAthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.antHillStone(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAthSoil(on root: SCNNode) {
        if root.childNode(withName: "htAthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.antHillSoil()
        so.position = SCNVector3(p.x + -0.05000000000000002, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addAthCloth(on root: SCNNode) {
        if root.childNode(withName: "htAthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.antHillCloth()
        c.position = SCNVector3(p.x + -0.05000000000000002, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAthBase(on root: SCNNode) {
        if root.childNode(withName: "htAthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.antHillBase()
        b.position = SCNVector3(p.x + -0.05000000000000002, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAthShadow(on root: SCNNode) {
        if root.childNode(withName: "htAthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAthShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.antHillShadow()
        sh.position = SCNVector3(p.x + -0.05000000000000002, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAntHillMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
