import SceneKit
import UIKit

/// Soft HT RaspberryCane accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRaspberryCaneLook3D {

    static func applyAll(on root: SCNNode) {
        addRasBlooms(on: root)
        addRasStems(on: root)
        addRasLeaves(on: root)
        addRasBees(on: root)
        addRasDew(on: root)
        addRasGrass(on: root)
        addRasButterfly(on: root)
        addRasStone(on: root)
        addRasSoil(on: root)
        addRasCloth(on: root)
        addRasBase(on: root)
        addRasShadow(on: root)
        polishRaspberryCaneMaterials(on: root)
    }

    private static func addRasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.raspberryCaneBloom(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.35, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRasStems(on root: SCNNode) {
        if root.childNode(withName: "htRasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.raspberryCaneStem(index: i)
            s.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.175, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.raspberryCaneLeaf(index: i)
            l.position = SCNVector3(p.x + -0.8500000000000001 + Float(i) * 0.12, 0.08, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRasBees(on root: SCNNode) {
        if root.childNode(withName: "htRasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.raspberryCaneBee(index: i)
            b.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.12, 0.47, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRasDew(on root: SCNNode) {
        if root.childNode(withName: "htRasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.raspberryCaneDew(index: i)
            d.position = SCNVector3(p.x + -0.75 + Float(i) * 0.08, 0.32999999999999996, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRasGrass(on root: SCNNode) {
        if root.childNode(withName: "htRasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.raspberryCaneGrass(index: i)
            g.position = SCNVector3(p.x + -0.9 + Float(i) * 0.1, 0.1, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.raspberryCaneButterfly(index: i)
            b.position = SCNVector3(p.x + -0.65 + Float(i) * 0.2, 0.53, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRasStone(on root: SCNNode) {
        if root.childNode(withName: "htRasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.raspberryCaneStone(index: i)
            s.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRasSoil(on root: SCNNode) {
        if root.childNode(withName: "htRasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.raspberryCaneSoil()
        s.position = SCNVector3(p.x + -0.65, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addRasCloth(on root: SCNNode) {
        if root.childNode(withName: "htRasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.raspberryCaneCloth()
        c.position = SCNVector3(p.x + -0.65, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRasBase(on root: SCNNode) {
        if root.childNode(withName: "htRasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.raspberryCaneBase()
        b.position = SCNVector3(p.x + -0.65, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRasShadow(on root: SCNNode) {
        if root.childNode(withName: "htRasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRasShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.raspberryCaneShadow()
        sh.position = SCNVector3(p.x + -0.65, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRaspberryCaneMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
