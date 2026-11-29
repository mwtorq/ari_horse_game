import SceneKit
import UIKit

/// Soft HT GeraniumPot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGeraniumPotLook3D {

    static func applyAll(on root: SCNNode) {
        addGerBlooms(on: root)
        addGerStems(on: root)
        addGerLeaves(on: root)
        addGerBees(on: root)
        addGerDew(on: root)
        addGerGrass(on: root)
        addGerButterfly(on: root)
        addGerStone(on: root)
        addGerSoil(on: root)
        addGerCloth(on: root)
        addGerBase(on: root)
        addGerShadow(on: root)
        polishGeraniumPotMaterials(on: root)
    }

    private static func addGerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.geraniumPotBloom(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.18, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGerStems(on root: SCNNode) {
        if root.childNode(withName: "htGerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let s = GeometryKit3D.geraniumPotStem(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.08, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.geraniumPotLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.07, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGerBees(on root: SCNNode) {
        if root.childNode(withName: "htGerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.geraniumPotBee(index: i)
            b.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.32, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGerDew(on root: SCNNode) {
        if root.childNode(withName: "htGerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.geraniumPotDew(index: i)
            d.position = SCNVector3(p.x + 0.9 + Float(i) * 0.08, 0.16, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGerGrass(on root: SCNNode) {
        if root.childNode(withName: "htGerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.geraniumPotGrass(index: i)
            g.position = SCNVector3(p.x + 0.75 + Float(i) * 0.1, 0.1, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.geraniumPotButterfly(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.2, 0.38, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGerStone(on root: SCNNode) {
        if root.childNode(withName: "htGerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.geraniumPotStone(index: i)
            s.position = SCNVector3(p.x + 0.7 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGerSoil(on root: SCNNode) {
        if root.childNode(withName: "htGerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerSoil"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.geraniumPotSoil()
        s.position = SCNVector3(p.x + 1.0, 0.03, p.z + -0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addGerCloth(on root: SCNNode) {
        if root.childNode(withName: "htGerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.geraniumPotCloth()
        c.position = SCNVector3(p.x + 1.0, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGerBase(on root: SCNNode) {
        if root.childNode(withName: "htGerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.geraniumPotBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGerShadow(on root: SCNNode) {
        if root.childNode(withName: "htGerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGerShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.geraniumPotShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGeraniumPotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
