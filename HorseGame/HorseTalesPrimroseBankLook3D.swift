import SceneKit
import UIKit

/// Soft HT PrimroseBank accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPrimroseBankLook3D {

    static func applyAll(on root: SCNNode) {
        addPrimBlooms(on: root)
        addPrimStems(on: root)
        addPrimLeaves(on: root)
        addPrimBees(on: root)
        addPrimDew(on: root)
        addPrimGrass(on: root)
        addPrimButterfly(on: root)
        addPrimStone(on: root)
        addPrimSoil(on: root)
        addPrimCloth(on: root)
        addPrimBase(on: root)
        addPrimShadow(on: root)
        polishPrimroseBankMaterials(on: root)
    }

    private static func addPrimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.primroseBankBloom(index: i)
            b.position = SCNVector3(p.x - 0.9 + Float(i % 4) * 0.12, 0.12, p.z - 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrimStems(on root: SCNNode) {
        if root.childNode(withName: "htPrimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.primroseBankStem(index: i)
            s.position = SCNVector3(p.x - 0.9 + Float(i % 4) * 0.12, 0.05, p.z - 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPrimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let l = GeometryKit3D.primroseBankLeaf(index: i)
            l.position = SCNVector3(p.x - 0.95 + Float(i) * 0.1, 0.06, p.z - 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrimBees(on root: SCNNode) {
        if root.childNode(withName: "htPrimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.primroseBankBee(index: i)
            b.position = SCNVector3(p.x - 0.8 + Float(i) * 0.12, 0.25, p.z - 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrimDew(on root: SCNNode) {
        if root.childNode(withName: "htPrimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.primroseBankDew(index: i)
            d.position = SCNVector3(p.x - 0.88 + Float(i) * 0.08, 0.14, p.z - 0.38)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrimGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.primroseBankGrass(index: i)
            g.position = SCNVector3(p.x - 1.0 + Float(i) * 0.1, 0.1, p.z - 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.primroseBankButterfly(index: i)
            b.position = SCNVector3(p.x - 0.7 + Float(i) * 0.2, 0.3, p.z - 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrimStone(on root: SCNNode) {
        if root.childNode(withName: "htPrimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.primroseBankStone(index: i)
            s.position = SCNVector3(p.x - 1.05 + Float(i) * 0.18, 0.05, p.z - 0.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPrimSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.primroseBankSoil()
        s.position = SCNVector3(p.x - 0.75, 0.03, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPrimCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.primroseBankCloth()
        c.position = SCNVector3(p.x - 0.75, 0.04, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPrimBase(on root: SCNNode) {
        if root.childNode(withName: "htPrimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.primroseBankBase()
        b.position = SCNVector3(p.x - 0.75, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPrimShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.primroseBankShadow()
        sh.position = SCNVector3(p.x - 0.75, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPrimroseBankMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
