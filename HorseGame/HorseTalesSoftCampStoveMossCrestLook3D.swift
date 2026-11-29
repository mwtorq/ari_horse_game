import SceneKit
import UIKit

/// Soft HT SoftCampStoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampStoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqkBlooms(on: root)
        addSqkStems(on: root)
        addSqkLeaves(on: root)
        addSqkBees(on: root)
        addSqkDew(on: root)
        addSqkGrass(on: root)
        addSqkButterfly(on: root)
        addSqkStone(on: root)
        addSqkSoil(on: root)
        addSqkCloth(on: root)
        addSqkBase(on: root)
        addSqkShadow(on: root)
        polishSoftCampStoveMossCrestMaterials(on: root)
    }

    private static func addSqkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampStoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqkStems(on root: SCNNode) {
        if root.childNode(withName: "htSqkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampStoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampStoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqkBees(on root: SCNNode) {
        if root.childNode(withName: "htSqkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampStoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqkDew(on root: SCNNode) {
        if root.childNode(withName: "htSqkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampStoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampStoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampStoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqkStone(on root: SCNNode) {
        if root.childNode(withName: "htSqkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampStoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCampStoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCampStoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqkBase(on root: SCNNode) {
        if root.childNode(withName: "htSqkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCampStoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCampStoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampStoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
