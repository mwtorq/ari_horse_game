import SceneKit
import UIKit

/// Soft HT ForsythiaSpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesForsythiaSprayLook3D {

    static func applyAll(on root: SCNNode) {
        addForBlooms(on: root)
        addForStems(on: root)
        addForLeaves(on: root)
        addForBees(on: root)
        addForDew(on: root)
        addForGrass(on: root)
        addForButterfly(on: root)
        addForStone(on: root)
        addForSoil(on: root)
        addForCloth(on: root)
        addForBase(on: root)
        addForShadow(on: root)
        polishForsythiaSprayMaterials(on: root)
    }

    private static func addForBlooms(on root: SCNNode) {
        if root.childNode(withName: "htForBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.forsythiaSprayBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.22, p.z + -0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addForStems(on root: SCNNode) {
        if root.childNode(withName: "htForStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let s = GeometryKit3D.forsythiaSprayStem(index: i)
            s.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.1, p.z + -0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addForLeaves(on root: SCNNode) {
        if root.childNode(withName: "htForLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.forsythiaSprayLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.08, p.z + -0.9500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addForBees(on root: SCNNode) {
        if root.childNode(withName: "htForBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.forsythiaSprayBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.36, p.z + -0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addForDew(on root: SCNNode) {
        if root.childNode(withName: "htForDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.forsythiaSprayDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.18, p.z + -0.85)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addForGrass(on root: SCNNode) {
        if root.childNode(withName: "htForGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.forsythiaSprayGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.1, p.z + -1.0)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addForButterfly(on root: SCNNode) {
        if root.childNode(withName: "htForButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.forsythiaSprayButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.42, p.z + -0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addForStone(on root: SCNNode) {
        if root.childNode(withName: "htForStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.forsythiaSprayStone(index: i)
            s.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + -0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addForSoil(on root: SCNNode) {
        if root.childNode(withName: "htForSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForSoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.forsythiaSpraySoil()
        s.position = SCNVector3(p.x + 0.55, 0.03, p.z + -0.85)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addForCloth(on root: SCNNode) {
        if root.childNode(withName: "htForCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.forsythiaSprayCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + -0.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addForBase(on root: SCNNode) {
        if root.childNode(withName: "htForBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.forsythiaSprayBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + -0.85)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addForShadow(on root: SCNNode) {
        if root.childNode(withName: "htForShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htForShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.forsythiaSprayShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + -0.85)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishForsythiaSprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
