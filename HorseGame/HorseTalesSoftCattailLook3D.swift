import SceneKit
import UIKit

/// Soft HT SoftCattail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattailLook3D {

    static func applyAll(on root: SCNNode) {
        addSctBlooms(on: root)
        addSctStems(on: root)
        addSctLeaves(on: root)
        addSctBees(on: root)
        addSctDew(on: root)
        addSctGrass(on: root)
        addSctButterfly(on: root)
        addSctStone(on: root)
        addSctSoil(on: root)
        addSctCloth(on: root)
        addSctBase(on: root)
        addSctShadow(on: root)
        polishSoftCattailMaterials(on: root)
    }

    private static func addSctBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSctBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattailBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.32, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSctStems(on root: SCNNode) {
        if root.childNode(withName: "htSctStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattailStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.16, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSctLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSctLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattailLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.35, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSctBees(on root: SCNNode) {
        if root.childNode(withName: "htSctBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattailBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.42, p.z + 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSctDew(on root: SCNNode) {
        if root.childNode(withName: "htSctDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattailDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.17, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSctGrass(on root: SCNNode) {
        if root.childNode(withName: "htSctGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattailGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.34, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSctButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSctButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattailButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.48, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSctStone(on root: SCNNode) {
        if root.childNode(withName: "htSctStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattailStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSctSoil(on root: SCNNode) {
        if root.childNode(withName: "htSctSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.softCattailSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSctCloth(on root: SCNNode) {
        if root.childNode(withName: "htSctCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.softCattailCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSctBase(on root: SCNNode) {
        if root.childNode(withName: "htSctBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.softCattailBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSctShadow(on root: SCNNode) {
        if root.childNode(withName: "htSctShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSctShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.softCattailShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftCattailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
