import SceneKit
import UIKit

/// Soft HT HyacinthRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHyacinthRowLook3D {

    static func applyAll(on root: SCNNode) {
        addHyaBlooms(on: root)
        addHyaStems(on: root)
        addHyaLeaves(on: root)
        addHyaBees(on: root)
        addHyaDew(on: root)
        addHyaGrass(on: root)
        addHyaButterfly(on: root)
        addHyaStone(on: root)
        addHyaSoil(on: root)
        addHyaCloth(on: root)
        addHyaBase(on: root)
        addHyaShadow(on: root)
        polishHyacinthRowMaterials(on: root)
    }

    private static func addHyaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHyaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.hyacinthRowBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.2, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyaStems(on root: SCNNode) {
        if root.childNode(withName: "htHyaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.hyacinthRowStem(index: i)
            s.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.1, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHyaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHyaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.hyacinthRowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.08, p.z + 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHyaBees(on root: SCNNode) {
        if root.childNode(withName: "htHyaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.hyacinthRowBee(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.12, 0.35, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyaDew(on root: SCNNode) {
        if root.childNode(withName: "htHyaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.hyacinthRowDew(index: i)
            d.position = SCNVector3(p.x + -0.35000000000000003 + Float(i) * 0.08, 0.18, p.z + 0.9500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHyaGrass(on root: SCNNode) {
        if root.childNode(withName: "htHyaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.hyacinthRowGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.1, p.z + 0.8)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHyaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHyaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.hyacinthRowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.4, p.z + 1.05)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyaStone(on root: SCNNode) {
        if root.childNode(withName: "htHyaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.hyacinthRowStone(index: i)
            s.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 1.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHyaSoil(on root: SCNNode) {
        if root.childNode(withName: "htHyaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hyacinthRowSoil()
        s.position = SCNVector3(p.x + -0.25, 0.03, p.z + 0.9500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHyaCloth(on root: SCNNode) {
        if root.childNode(withName: "htHyaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.hyacinthRowCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 0.9500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHyaBase(on root: SCNNode) {
        if root.childNode(withName: "htHyaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hyacinthRowBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 0.9500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHyaShadow(on root: SCNNode) {
        if root.childNode(withName: "htHyaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyaShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.hyacinthRowShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 0.9500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHyacinthRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
