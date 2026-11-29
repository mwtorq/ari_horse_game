import SceneKit
import UIKit

/// Soft HT SoftChestnut accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChestnutLook3D {

    static func applyAll(on root: SCNNode) {
        addScnBlooms(on: root)
        addScnStems(on: root)
        addScnLeaves(on: root)
        addScnBees(on: root)
        addScnDew(on: root)
        addScnGrass(on: root)
        addScnButterfly(on: root)
        addScnStone(on: root)
        addScnSoil(on: root)
        addScnCloth(on: root)
        addScnBase(on: root)
        addScnShadow(on: root)
        polishSoftChestnutMaterials(on: root)
    }

    private static func addScnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChestnutBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScnStems(on root: SCNNode) {
        if root.childNode(withName: "htScnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChestnutStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChestnutLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScnBees(on root: SCNNode) {
        if root.childNode(withName: "htScnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChestnutBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScnDew(on root: SCNNode) {
        if root.childNode(withName: "htScnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChestnutDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScnGrass(on root: SCNNode) {
        if root.childNode(withName: "htScnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChestnutGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChestnutButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScnStone(on root: SCNNode) {
        if root.childNode(withName: "htScnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChestnutStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScnSoil(on root: SCNNode) {
        if root.childNode(withName: "htScnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestnutSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScnCloth(on root: SCNNode) {
        if root.childNode(withName: "htScnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestnutCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScnBase(on root: SCNNode) {
        if root.childNode(withName: "htScnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestnutBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScnShadow(on root: SCNNode) {
        if root.childNode(withName: "htScnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScnShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestnutShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChestnutMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
