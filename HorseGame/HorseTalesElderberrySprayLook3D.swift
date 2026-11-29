import SceneKit
import UIKit

/// Soft HT ElderberrySpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesElderberrySprayLook3D {

    static func applyAll(on root: SCNNode) {
        addEldBlooms(on: root)
        addEldStems(on: root)
        addEldLeaves(on: root)
        addEldBees(on: root)
        addEldDew(on: root)
        addEldGrass(on: root)
        addEldButterfly(on: root)
        addEldStone(on: root)
        addEldSoil(on: root)
        addEldCloth(on: root)
        addEldBase(on: root)
        addEldShadow(on: root)
        polishElderberrySprayMaterials(on: root)
    }

    private static func addEldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.elderberrySprayBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.4, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEldStems(on root: SCNNode) {
        if root.childNode(withName: "htEldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.elderberrySprayStem(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.2, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addEldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.elderberrySprayLeaf(index: i)
            l.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.08, p.z + 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEldBees(on root: SCNNode) {
        if root.childNode(withName: "htEldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.elderberrySprayBee(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i) * 0.12, 0.52, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEldDew(on root: SCNNode) {
        if root.childNode(withName: "htEldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.elderberrySprayDew(index: i)
            d.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.38, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEldGrass(on root: SCNNode) {
        if root.childNode(withName: "htEldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.elderberrySprayGrass(index: i)
            g.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.1, p.z + 0.19999999999999998)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.elderberrySprayButterfly(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.2, 0.5800000000000001, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEldStone(on root: SCNNode) {
        if root.childNode(withName: "htEldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.elderberrySprayStone(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.18, 0.05, p.z + 0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addEldSoil(on root: SCNNode) {
        if root.childNode(withName: "htEldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.elderberrySpraySoil()
        s.position = SCNVector3(p.x + 1.15, 0.03, p.z + 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addEldCloth(on root: SCNNode) {
        if root.childNode(withName: "htEldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.elderberrySprayCloth()
        c.position = SCNVector3(p.x + 1.15, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addEldBase(on root: SCNNode) {
        if root.childNode(withName: "htEldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.elderberrySprayBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addEldShadow(on root: SCNNode) {
        if root.childNode(withName: "htEldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEldShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.elderberrySprayShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishElderberrySprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
