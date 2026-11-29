import SceneKit
import UIKit

/// Soft HT FernSpiral accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFernSpiralLook3D {

    static func applyAll(on root: SCNNode) {
        addFerBlooms(on: root)
        addFerStems(on: root)
        addFerLeaves(on: root)
        addFerBees(on: root)
        addFerDew(on: root)
        addFerGrass(on: root)
        addFerButterfly(on: root)
        addFerStone(on: root)
        addFerSoil(on: root)
        addFerCloth(on: root)
        addFerBase(on: root)
        addFerShadow(on: root)
        polishFernSpiralMaterials(on: root)
    }

    private static func addFerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.fernSpiralBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.25, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFerStems(on root: SCNNode) {
        if root.childNode(withName: "htFerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.fernSpiralStem(index: i)
            s.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.125, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.fernSpiralLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.08, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFerBees(on root: SCNNode) {
        if root.childNode(withName: "htFerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.fernSpiralBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.37, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFerDew(on root: SCNNode) {
        if root.childNode(withName: "htFerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.fernSpiralDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.23, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFerGrass(on root: SCNNode) {
        if root.childNode(withName: "htFerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.fernSpiralGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.fernSpiralButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.43, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFerStone(on root: SCNNode) {
        if root.childNode(withName: "htFerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.fernSpiralStone(index: i)
            s.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFerSoil(on root: SCNNode) {
        if root.childNode(withName: "htFerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.fernSpiralSoil()
        s.position = SCNVector3(p.x + -0.35, 0.03, p.z + 0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addFerCloth(on root: SCNNode) {
        if root.childNode(withName: "htFerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.fernSpiralCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFerBase(on root: SCNNode) {
        if root.childNode(withName: "htFerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.fernSpiralBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFerShadow(on root: SCNNode) {
        if root.childNode(withName: "htFerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFerShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.fernSpiralShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFernSpiralMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
