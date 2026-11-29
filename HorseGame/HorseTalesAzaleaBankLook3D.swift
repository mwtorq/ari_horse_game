import SceneKit
import UIKit

/// Soft HT AzaleaBank accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAzaleaBankLook3D {

    static func applyAll(on root: SCNNode) {
        addAzaBlooms(on: root)
        addAzaStems(on: root)
        addAzaLeaves(on: root)
        addAzaBees(on: root)
        addAzaDew(on: root)
        addAzaGrass(on: root)
        addAzaButterfly(on: root)
        addAzaStone(on: root)
        addAzaSoil(on: root)
        addAzaCloth(on: root)
        addAzaBase(on: root)
        addAzaShadow(on: root)
        polishAzaleaBankMaterials(on: root)
    }

    private static func addAzaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAzaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.azaleaBankBloom(index: i)
            b.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.25, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAzaStems(on root: SCNNode) {
        if root.childNode(withName: "htAzaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.azaleaBankStem(index: i)
            s.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.12, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addAzaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAzaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.azaleaBankLeaf(index: i)
            l.position = SCNVector3(p.x + -1.25 + Float(i) * 0.12, 0.08, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAzaBees(on root: SCNNode) {
        if root.childNode(withName: "htAzaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.azaleaBankBee(index: i)
            b.position = SCNVector3(p.x + -1.0999999999999999 + Float(i) * 0.12, 0.4, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAzaDew(on root: SCNNode) {
        if root.childNode(withName: "htAzaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.azaleaBankDew(index: i)
            d.position = SCNVector3(p.x + -1.15 + Float(i) * 0.08, 0.2, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAzaGrass(on root: SCNNode) {
        if root.childNode(withName: "htAzaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.azaleaBankGrass(index: i)
            g.position = SCNVector3(p.x + -1.3 + Float(i) * 0.1, 0.1, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAzaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAzaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.azaleaBankButterfly(index: i)
            b.position = SCNVector3(p.x + -1.05 + Float(i) * 0.2, 0.45, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAzaStone(on root: SCNNode) {
        if root.childNode(withName: "htAzaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.azaleaBankStone(index: i)
            s.position = SCNVector3(p.x + -1.3499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addAzaSoil(on root: SCNNode) {
        if root.childNode(withName: "htAzaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.azaleaBankSoil()
        s.position = SCNVector3(p.x + -1.05, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addAzaCloth(on root: SCNNode) {
        if root.childNode(withName: "htAzaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.azaleaBankCloth()
        c.position = SCNVector3(p.x + -1.05, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAzaBase(on root: SCNNode) {
        if root.childNode(withName: "htAzaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.azaleaBankBase()
        b.position = SCNVector3(p.x + -1.05, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAzaShadow(on root: SCNNode) {
        if root.childNode(withName: "htAzaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAzaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.azaleaBankShadow()
        sh.position = SCNVector3(p.x + -1.05, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAzaleaBankMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
