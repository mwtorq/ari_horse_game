import SceneKit
import UIKit

/// Soft HT SoftTreeLungwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeLungwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTluBlooms(on: root)
        addTluStems(on: root)
        addTluLeaves(on: root)
        addTluBees(on: root)
        addTluDew(on: root)
        addTluGrass(on: root)
        addTluButterfly(on: root)
        addTluStone(on: root)
        addTluSoil(on: root)
        addTluCloth(on: root)
        addTluBase(on: root)
        addTluShadow(on: root)
        polishSoftTreeLungwortCrestMaterials(on: root)
    }

    private static func addTluBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTluBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeLungwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTluStems(on root: SCNNode) {
        if root.childNode(withName: "htTluStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeLungwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTluLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTluLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeLungwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTluBees(on root: SCNNode) {
        if root.childNode(withName: "htTluBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeLungwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTluDew(on root: SCNNode) {
        if root.childNode(withName: "htTluDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeLungwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTluGrass(on root: SCNNode) {
        if root.childNode(withName: "htTluGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeLungwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTluButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTluButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeLungwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTluStone(on root: SCNNode) {
        if root.childNode(withName: "htTluStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeLungwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTluSoil(on root: SCNNode) {
        if root.childNode(withName: "htTluSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTreeLungwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTluCloth(on root: SCNNode) {
        if root.childNode(withName: "htTluCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTreeLungwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTluBase(on root: SCNNode) {
        if root.childNode(withName: "htTluBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTreeLungwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTluShadow(on root: SCNNode) {
        if root.childNode(withName: "htTluShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTluShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTreeLungwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeLungwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
