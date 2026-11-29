import SceneKit
import UIKit

/// Soft HT Wintergreen accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWintergreenLook3D {

    static func applyAll(on root: SCNNode) {
        addWtgBlooms(on: root)
        addWtgStems(on: root)
        addWtgLeaves(on: root)
        addWtgBees(on: root)
        addWtgDew(on: root)
        addWtgGrass(on: root)
        addWtgButterfly(on: root)
        addWtgStone(on: root)
        addWtgSoil(on: root)
        addWtgCloth(on: root)
        addWtgBase(on: root)
        addWtgShadow(on: root)
        polishWintergreenMaterials(on: root)
    }

    private static func addWtgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWtgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.wintergreenBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.07, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtgStems(on root: SCNNode) {
        if root.childNode(withName: "htWtgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.wintergreenStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.035, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWtgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.wintergreenLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.1, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWtgBees(on root: SCNNode) {
        if root.childNode(withName: "htWtgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.wintergreenBee(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.12, 0.13, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtgDew(on root: SCNNode) {
        if root.childNode(withName: "htWtgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.wintergreenDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.045, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWtgGrass(on root: SCNNode) {
        if root.childNode(withName: "htWtgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.wintergreenGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.09, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWtgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWtgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.wintergreenButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.19, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtgStone(on root: SCNNode) {
        if root.childNode(withName: "htWtgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.wintergreenStone(index: i)
            st.position = SCNVector3(p.x + -0.45 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtgSoil(on root: SCNNode) {
        if root.childNode(withName: "htWtgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.wintergreenSoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWtgCloth(on root: SCNNode) {
        if root.childNode(withName: "htWtgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.wintergreenCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWtgBase(on root: SCNNode) {
        if root.childNode(withName: "htWtgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.wintergreenBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWtgShadow(on root: SCNNode) {
        if root.childNode(withName: "htWtgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtgShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.wintergreenShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWintergreenMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
