import SceneKit
import UIKit

/// Soft HT SoftAspen accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAspenLook3D {

    static func applyAll(on root: SCNNode) {
        addSasBlooms(on: root)
        addSasStems(on: root)
        addSasLeaves(on: root)
        addSasBees(on: root)
        addSasDew(on: root)
        addSasGrass(on: root)
        addSasButterfly(on: root)
        addSasStone(on: root)
        addSasSoil(on: root)
        addSasCloth(on: root)
        addSasBase(on: root)
        addSasShadow(on: root)
        polishSoftAspenMaterials(on: root)
    }

    private static func addSasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAspenBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSasStems(on root: SCNNode) {
        if root.childNode(withName: "htSasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAspenStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAspenLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSasBees(on root: SCNNode) {
        if root.childNode(withName: "htSasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAspenBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSasDew(on root: SCNNode) {
        if root.childNode(withName: "htSasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAspenDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSasGrass(on root: SCNNode) {
        if root.childNode(withName: "htSasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAspenGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAspenButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSasStone(on root: SCNNode) {
        if root.childNode(withName: "htSasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAspenStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSasSoil(on root: SCNNode) {
        if root.childNode(withName: "htSasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softAspenSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSasCloth(on root: SCNNode) {
        if root.childNode(withName: "htSasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softAspenCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSasBase(on root: SCNNode) {
        if root.childNode(withName: "htSasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softAspenBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSasShadow(on root: SCNNode) {
        if root.childNode(withName: "htSasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSasShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softAspenShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftAspenMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
