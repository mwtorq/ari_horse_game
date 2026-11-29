import SceneKit
import UIKit

/// Soft HT SoftReed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReedLook3D {

    static func applyAll(on root: SCNNode) {
        addSrdBlooms(on: root)
        addSrdStems(on: root)
        addSrdLeaves(on: root)
        addSrdBees(on: root)
        addSrdDew(on: root)
        addSrdGrass(on: root)
        addSrdButterfly(on: root)
        addSrdStone(on: root)
        addSrdSoil(on: root)
        addSrdCloth(on: root)
        addSrdBase(on: root)
        addSrdShadow(on: root)
        polishSoftReedMaterials(on: root)
    }

    private static func addSrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReedBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.28, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrdStems(on root: SCNNode) {
        if root.childNode(withName: "htSrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReedStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.14, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReedLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.31, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrdBees(on root: SCNNode) {
        if root.childNode(withName: "htSrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReedBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrdDew(on root: SCNNode) {
        if root.childNode(withName: "htSrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReedDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.15, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReedGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.3, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReedButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.44, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrdStone(on root: SCNNode) {
        if root.childNode(withName: "htSrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReedStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.softReedSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.softReedCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSrdBase(on root: SCNNode) {
        if root.childNode(withName: "htSrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.softReedBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrdShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.softReedShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftReedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
