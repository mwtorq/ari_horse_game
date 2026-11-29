import SceneKit
import UIKit

/// Soft HT SoftCherry accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherryLook3D {

    static func applyAll(on root: SCNNode) {
        addScyBlooms(on: root)
        addScyStems(on: root)
        addScyLeaves(on: root)
        addScyBees(on: root)
        addScyDew(on: root)
        addScyGrass(on: root)
        addScyButterfly(on: root)
        addScyStone(on: root)
        addScySoil(on: root)
        addScyCloth(on: root)
        addScyBase(on: root)
        addScyShadow(on: root)
        polishSoftCherryMaterials(on: root)
    }

    private static func addScyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScyStems(on root: SCNNode) {
        if root.childNode(withName: "htScyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScyBees(on root: SCNNode) {
        if root.childNode(withName: "htScyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScyDew(on root: SCNNode) {
        if root.childNode(withName: "htScyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScyGrass(on root: SCNNode) {
        if root.childNode(withName: "htScyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScyStone(on root: SCNNode) {
        if root.childNode(withName: "htScyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScySoil(on root: SCNNode) {
        if root.childNode(withName: "htScySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCherrySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScyCloth(on root: SCNNode) {
        if root.childNode(withName: "htScyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCherryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScyBase(on root: SCNNode) {
        if root.childNode(withName: "htScyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCherryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScyShadow(on root: SCNNode) {
        if root.childNode(withName: "htScyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCherryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
