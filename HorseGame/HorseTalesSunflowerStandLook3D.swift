import SceneKit
import UIKit

/// Soft HT SunflowerStand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSunflowerStandLook3D {

    static func applyAll(on root: SCNNode) {
        addSunBlooms(on: root)
        addSunStems(on: root)
        addSunLeaves(on: root)
        addSunBees(on: root)
        addSunDew(on: root)
        addSunGrass(on: root)
        addSunButterfly(on: root)
        addSunStone(on: root)
        addSunSoil(on: root)
        addSunCloth(on: root)
        addSunBase(on: root)
        addSunShadow(on: root)
        polishSunflowerStandMaterials(on: root)
    }

    private static func addSunBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSunBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.sunflowerStandBloom(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.2, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSunStems(on root: SCNNode) {
        if root.childNode(withName: "htSunStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.sunflowerStandStem(index: i)
            s.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.1, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSunLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSunLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.sunflowerStandLeaf(index: i)
            l.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.08, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSunBees(on root: SCNNode) {
        if root.childNode(withName: "htSunBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.sunflowerStandBee(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.12, 0.35, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSunDew(on root: SCNNode) {
        if root.childNode(withName: "htSunDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.sunflowerStandDew(index: i)
            d.position = SCNVector3(p.x + 0.8500000000000001 + Float(i) * 0.08, 0.18, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSunGrass(on root: SCNNode) {
        if root.childNode(withName: "htSunGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.sunflowerStandGrass(index: i)
            g.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.1, 0.1, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSunButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSunButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.sunflowerStandButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.2, 0.4, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSunStone(on root: SCNNode) {
        if root.childNode(withName: "htSunStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.sunflowerStandStone(index: i)
            s.position = SCNVector3(p.x + 0.65 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSunSoil(on root: SCNNode) {
        if root.childNode(withName: "htSunSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.sunflowerStandSoil()
        s.position = SCNVector3(p.x + 0.9500000000000001, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addSunCloth(on root: SCNNode) {
        if root.childNode(withName: "htSunCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.sunflowerStandCloth()
        c.position = SCNVector3(p.x + 0.9500000000000001, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSunBase(on root: SCNNode) {
        if root.childNode(withName: "htSunBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.sunflowerStandBase()
        b.position = SCNVector3(p.x + 0.9500000000000001, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSunShadow(on root: SCNNode) {
        if root.childNode(withName: "htSunShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.sunflowerStandShadow()
        sh.position = SCNVector3(p.x + 0.9500000000000001, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSunflowerStandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
