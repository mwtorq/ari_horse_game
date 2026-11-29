import SceneKit
import UIKit

/// Soft HT DogwoodSpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDogwoodSprayLook3D {

    static func applyAll(on root: SCNNode) {
        addDogBlooms(on: root)
        addDogStems(on: root)
        addDogLeaves(on: root)
        addDogBees(on: root)
        addDogDew(on: root)
        addDogGrass(on: root)
        addDogButterfly(on: root)
        addDogStone(on: root)
        addDogSoil(on: root)
        addDogCloth(on: root)
        addDogBase(on: root)
        addDogShadow(on: root)
        polishDogwoodSprayMaterials(on: root)
    }

    private static func addDogBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDogBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.dogwoodSprayBloom(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.22, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDogStems(on root: SCNNode) {
        if root.childNode(withName: "htDogStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.dogwoodSprayStem(index: i)
            s.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.1, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDogLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDogLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.dogwoodSprayLeaf(index: i)
            l.position = SCNVector3(p.x + -1.05 + Float(i) * 0.12, 0.08, p.z + 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDogBees(on root: SCNNode) {
        if root.childNode(withName: "htDogBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.dogwoodSprayBee(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i) * 0.12, 0.36, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDogDew(on root: SCNNode) {
        if root.childNode(withName: "htDogDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.dogwoodSprayDew(index: i)
            d.position = SCNVector3(p.x + -0.95 + Float(i) * 0.08, 0.18, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDogGrass(on root: SCNNode) {
        if root.childNode(withName: "htDogGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.dogwoodSprayGrass(index: i)
            g.position = SCNVector3(p.x + -1.1 + Float(i) * 0.1, 0.1, p.z + 0.19999999999999998)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDogButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDogButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.dogwoodSprayButterfly(index: i)
            b.position = SCNVector3(p.x + -0.85 + Float(i) * 0.2, 0.42, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDogStone(on root: SCNNode) {
        if root.childNode(withName: "htDogStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.dogwoodSprayStone(index: i)
            s.position = SCNVector3(p.x + -1.15 + Float(i) * 0.18, 0.05, p.z + 0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDogSoil(on root: SCNNode) {
        if root.childNode(withName: "htDogSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.dogwoodSpraySoil()
        s.position = SCNVector3(p.x + -0.85, 0.03, p.z + 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addDogCloth(on root: SCNNode) {
        if root.childNode(withName: "htDogCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.dogwoodSprayCloth()
        c.position = SCNVector3(p.x + -0.85, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDogBase(on root: SCNNode) {
        if root.childNode(withName: "htDogBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.dogwoodSprayBase()
        b.position = SCNVector3(p.x + -0.85, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDogShadow(on root: SCNNode) {
        if root.childNode(withName: "htDogShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDogShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.dogwoodSprayShadow()
        sh.position = SCNVector3(p.x + -0.85, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDogwoodSprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
