import SceneKit
import UIKit

/// Soft HT GrapeArbor accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGrapeArborLook3D {

    static func applyAll(on root: SCNNode) {
        addGraBlooms(on: root)
        addGraStems(on: root)
        addGraLeaves(on: root)
        addGraBees(on: root)
        addGraDew(on: root)
        addGraGrass(on: root)
        addGraButterfly(on: root)
        addGraStone(on: root)
        addGraSoil(on: root)
        addGraCloth(on: root)
        addGraBase(on: root)
        addGraShadow(on: root)
        polishGrapeArborMaterials(on: root)
    }

    private static func addGraBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGraBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.grapeArborBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.35, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGraStems(on root: SCNNode) {
        if root.childNode(withName: "htGraStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.grapeArborStem(index: i)
            s.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.175, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGraLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGraLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.grapeArborLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.1, p.z + 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGraBees(on root: SCNNode) {
        if root.childNode(withName: "htGraBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.grapeArborBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.5, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGraDew(on root: SCNNode) {
        if root.childNode(withName: "htGraDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.grapeArborDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.32999999999999996, p.z + 0.9500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGraGrass(on root: SCNNode) {
        if root.childNode(withName: "htGraGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.grapeArborGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.1, p.z + 0.8)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGraButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGraButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.grapeArborButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.55, p.z + 1.05)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGraStone(on root: SCNNode) {
        if root.childNode(withName: "htGraStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.grapeArborStone(index: i)
            s.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 1.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGraSoil(on root: SCNNode) {
        if root.childNode(withName: "htGraSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.grapeArborSoil()
        s.position = SCNVector3(p.x + 0.75, 0.03, p.z + 0.9500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addGraCloth(on root: SCNNode) {
        if root.childNode(withName: "htGraCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.grapeArborCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + 0.9500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGraBase(on root: SCNNode) {
        if root.childNode(withName: "htGraBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.grapeArborBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + 0.9500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGraShadow(on root: SCNNode) {
        if root.childNode(withName: "htGraShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGraShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.grapeArborShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + 0.9500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGrapeArborMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
