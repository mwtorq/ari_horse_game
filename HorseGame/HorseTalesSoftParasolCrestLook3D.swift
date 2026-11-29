import SceneKit
import UIKit

/// Soft HT SoftParasolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParasolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPauBlooms(on: root)
        addPauStems(on: root)
        addPauLeaves(on: root)
        addPauBees(on: root)
        addPauDew(on: root)
        addPauGrass(on: root)
        addPauButterfly(on: root)
        addPauStone(on: root)
        addPauSoil(on: root)
        addPauCloth(on: root)
        addPauBase(on: root)
        addPauShadow(on: root)
        polishSoftParasolCrestMaterials(on: root)
    }

    private static func addPauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softParasolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPauStems(on root: SCNNode) {
        if root.childNode(withName: "htPauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softParasolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softParasolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPauBees(on root: SCNNode) {
        if root.childNode(withName: "htPauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softParasolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPauDew(on root: SCNNode) {
        if root.childNode(withName: "htPauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softParasolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPauGrass(on root: SCNNode) {
        if root.childNode(withName: "htPauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softParasolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softParasolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPauStone(on root: SCNNode) {
        if root.childNode(withName: "htPauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softParasolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPauSoil(on root: SCNNode) {
        if root.childNode(withName: "htPauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softParasolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPauCloth(on root: SCNNode) {
        if root.childNode(withName: "htPauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softParasolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPauBase(on root: SCNNode) {
        if root.childNode(withName: "htPauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softParasolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPauShadow(on root: SCNNode) {
        if root.childNode(withName: "htPauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPauShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softParasolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParasolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
