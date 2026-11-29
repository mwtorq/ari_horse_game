import SceneKit
import UIKit

/// Soft HT MarshMarigold accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarshMarigoldLook3D {

    static func applyAll(on root: SCNNode) {
        addMmgBlooms(on: root)
        addMmgStems(on: root)
        addMmgLeaves(on: root)
        addMmgBees(on: root)
        addMmgDew(on: root)
        addMmgGrass(on: root)
        addMmgButterfly(on: root)
        addMmgStone(on: root)
        addMmgSoil(on: root)
        addMmgCloth(on: root)
        addMmgBase(on: root)
        addMmgShadow(on: root)
        polishMarshMarigoldMaterials(on: root)
    }

    private static func addMmgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.marshMarigoldBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.12, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmgStems(on root: SCNNode) {
        if root.childNode(withName: "htMmgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.marshMarigoldStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.06, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.marshMarigoldLeaf(index: i)
            l.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.15, p.z + -0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmgBees(on root: SCNNode) {
        if root.childNode(withName: "htMmgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.marshMarigoldBee(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.12, 0.2, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmgDew(on root: SCNNode) {
        if root.childNode(withName: "htMmgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.marshMarigoldDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.07, p.z + -0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmgGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.marshMarigoldGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.14, p.z + -0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.marshMarigoldButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.26, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmgStone(on root: SCNNode) {
        if root.childNode(withName: "htMmgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.marshMarigoldStone(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i) * 0.18, 0.05, p.z + -0.15)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmgSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.marshMarigoldSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.25)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMmgCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.marshMarigoldCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMmgBase(on root: SCNNode) {
        if root.childNode(withName: "htMmgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.marshMarigoldBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMmgShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmgShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.marshMarigoldShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMarshMarigoldMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
