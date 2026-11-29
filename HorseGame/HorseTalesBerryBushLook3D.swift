import SceneKit
import UIKit

/// Soft HT BerryBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBerryBushLook3D {

    static func applyAll(on root: SCNNode) {
        addBerBlooms(on: root)
        addBerStems(on: root)
        addBerLeaves(on: root)
        addBerBees(on: root)
        addBerDew(on: root)
        addBerGrass(on: root)
        addBerButterfly(on: root)
        addBerStone(on: root)
        addBerSoil(on: root)
        addBerCloth(on: root)
        addBerBase(on: root)
        addBerShadow(on: root)
        polishBerryBushMaterials(on: root)
    }

    private static func addBerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.berryBushBloom(index: i)
            b.position = SCNVector3(p.x + -1.1 + Float(i % 4) * 0.12, 0.28, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBerStems(on root: SCNNode) {
        if root.childNode(withName: "htBerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.berryBushStem(index: i)
            s.position = SCNVector3(p.x + -1.1 + Float(i % 4) * 0.12, 0.14, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.berryBushLeaf(index: i)
            l.position = SCNVector3(p.x + -1.1500000000000001 + Float(i) * 0.12, 0.08, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBerBees(on root: SCNNode) {
        if root.childNode(withName: "htBerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.berryBushBee(index: i)
            b.position = SCNVector3(p.x + -1.0 + Float(i) * 0.12, 0.4, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBerDew(on root: SCNNode) {
        if root.childNode(withName: "htBerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.berryBushDew(index: i)
            d.position = SCNVector3(p.x + -1.05 + Float(i) * 0.08, 0.26, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBerGrass(on root: SCNNode) {
        if root.childNode(withName: "htBerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.berryBushGrass(index: i)
            g.position = SCNVector3(p.x + -1.2000000000000002 + Float(i) * 0.1, 0.1, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.berryBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.2, 0.46, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBerStone(on root: SCNNode) {
        if root.childNode(withName: "htBerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.berryBushStone(index: i)
            s.position = SCNVector3(p.x + -1.25 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBerSoil(on root: SCNNode) {
        if root.childNode(withName: "htBerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.berryBushSoil()
        s.position = SCNVector3(p.x + -0.9500000000000001, 0.03, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBerCloth(on root: SCNNode) {
        if root.childNode(withName: "htBerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.berryBushCloth()
        c.position = SCNVector3(p.x + -0.9500000000000001, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBerBase(on root: SCNNode) {
        if root.childNode(withName: "htBerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.berryBushBase()
        b.position = SCNVector3(p.x + -0.9500000000000001, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBerShadow(on root: SCNNode) {
        if root.childNode(withName: "htBerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBerShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.berryBushShadow()
        sh.position = SCNVector3(p.x + -0.9500000000000001, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBerryBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
