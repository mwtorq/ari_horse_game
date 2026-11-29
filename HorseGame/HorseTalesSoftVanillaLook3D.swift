import SceneKit
import UIKit

/// Soft HT SoftVanilla accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVanillaLook3D {

    static func applyAll(on root: SCNNode) {
        addSvnBlooms(on: root)
        addSvnStems(on: root)
        addSvnLeaves(on: root)
        addSvnBees(on: root)
        addSvnDew(on: root)
        addSvnGrass(on: root)
        addSvnButterfly(on: root)
        addSvnStone(on: root)
        addSvnSoil(on: root)
        addSvnCloth(on: root)
        addSvnBase(on: root)
        addSvnShadow(on: root)
        polishSoftVanillaMaterials(on: root)
    }

    private static func addSvnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVanillaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvnStems(on root: SCNNode) {
        if root.childNode(withName: "htSvnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVanillaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVanillaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvnBees(on root: SCNNode) {
        if root.childNode(withName: "htSvnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVanillaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvnDew(on root: SCNNode) {
        if root.childNode(withName: "htSvnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVanillaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVanillaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVanillaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvnStone(on root: SCNNode) {
        if root.childNode(withName: "htSvnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVanillaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvnBase(on root: SCNNode) {
        if root.childNode(withName: "htSvnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVanillaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
