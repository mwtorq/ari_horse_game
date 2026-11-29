import SceneKit
import UIKit

/// Soft HT BirchBarkStack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirchBarkStackLook3D {

    static func applyAll(on root: SCNNode) {
        addBirBlooms(on: root)
        addBirStems(on: root)
        addBirLeaves(on: root)
        addBirBees(on: root)
        addBirDew(on: root)
        addBirGrass(on: root)
        addBirButterfly(on: root)
        addBirStone(on: root)
        addBirSoil(on: root)
        addBirCloth(on: root)
        addBirBase(on: root)
        addBirShadow(on: root)
        polishBirchBarkStackMaterials(on: root)
    }

    private static func addBirBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBirBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.birchBarkStackBloom(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.18, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBirStems(on root: SCNNode) {
        if root.childNode(withName: "htBirStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.birchBarkStackStem(index: i)
            s.position = SCNVector3(p.x + -1.0 + Float(i % 4) * 0.12, 0.09, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBirLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBirLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.birchBarkStackLeaf(index: i)
            l.position = SCNVector3(p.x + -1.05 + Float(i) * 0.12, 0.08, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBirBees(on root: SCNNode) {
        if root.childNode(withName: "htBirBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.birchBarkStackBee(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i) * 0.12, 0.3, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBirDew(on root: SCNNode) {
        if root.childNode(withName: "htBirDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.birchBarkStackDew(index: i)
            d.position = SCNVector3(p.x + -0.95 + Float(i) * 0.08, 0.16, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBirGrass(on root: SCNNode) {
        if root.childNode(withName: "htBirGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.birchBarkStackGrass(index: i)
            g.position = SCNVector3(p.x + -1.1 + Float(i) * 0.1, 0.1, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBirButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBirButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.birchBarkStackButterfly(index: i)
            b.position = SCNVector3(p.x + -0.85 + Float(i) * 0.2, 0.36, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBirStone(on root: SCNNode) {
        if root.childNode(withName: "htBirStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.birchBarkStackStone(index: i)
            s.position = SCNVector3(p.x + -1.15 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBirSoil(on root: SCNNode) {
        if root.childNode(withName: "htBirSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.birchBarkStackSoil()
        s.position = SCNVector3(p.x + -0.85, 0.03, p.z + -0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBirCloth(on root: SCNNode) {
        if root.childNode(withName: "htBirCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.birchBarkStackCloth()
        c.position = SCNVector3(p.x + -0.85, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBirBase(on root: SCNNode) {
        if root.childNode(withName: "htBirBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.birchBarkStackBase()
        b.position = SCNVector3(p.x + -0.85, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBirShadow(on root: SCNNode) {
        if root.childNode(withName: "htBirShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.birchBarkStackShadow()
        sh.position = SCNVector3(p.x + -0.85, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBirchBarkStackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
