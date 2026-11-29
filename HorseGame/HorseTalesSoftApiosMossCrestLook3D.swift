import SceneKit
import UIKit

/// Soft HT SoftApiosMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApiosMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABEBlooms(on: root)
        addABEStems(on: root)
        addABELeaves(on: root)
        addABEBees(on: root)
        addABEDew(on: root)
        addABEGrass(on: root)
        addABEButterfly(on: root)
        addABEStone(on: root)
        addABESoil(on: root)
        addABECloth(on: root)
        addABEBase(on: root)
        addABEShadow(on: root)
        polishSoftApiosMossCrestMaterials(on: root)
    }

    private static func addABEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softApiosMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABEStems(on root: SCNNode) {
        if root.childNode(withName: "htABEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softApiosMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABELeaves(on root: SCNNode) {
        if root.childNode(withName: "htABELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softApiosMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABEBees(on root: SCNNode) {
        if root.childNode(withName: "htABEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softApiosMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABEDew(on root: SCNNode) {
        if root.childNode(withName: "htABEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softApiosMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABEGrass(on root: SCNNode) {
        if root.childNode(withName: "htABEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softApiosMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softApiosMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABEStone(on root: SCNNode) {
        if root.childNode(withName: "htABEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softApiosMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABESoil(on root: SCNNode) {
        if root.childNode(withName: "htABESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softApiosMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABECloth(on root: SCNNode) {
        if root.childNode(withName: "htABECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softApiosMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABEBase(on root: SCNNode) {
        if root.childNode(withName: "htABEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softApiosMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABEShadow(on root: SCNNode) {
        if root.childNode(withName: "htABEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softApiosMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApiosMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
