import SceneKit
import UIKit

/// Soft HT SoftRecipeBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRecipeBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVEBlooms(on: root)
        addDVEStems(on: root)
        addDVELeaves(on: root)
        addDVEBees(on: root)
        addDVEDew(on: root)
        addDVEGrass(on: root)
        addDVEButterfly(on: root)
        addDVEStone(on: root)
        addDVESoil(on: root)
        addDVECloth(on: root)
        addDVEBase(on: root)
        addDVEShadow(on: root)
        polishSoftRecipeBoxMossCrestMaterials(on: root)
    }

    private static func addDVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRecipeBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVEStems(on root: SCNNode) {
        if root.childNode(withName: "htDVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRecipeBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRecipeBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVEBees(on root: SCNNode) {
        if root.childNode(withName: "htDVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRecipeBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVEDew(on root: SCNNode) {
        if root.childNode(withName: "htDVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRecipeBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRecipeBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRecipeBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVEStone(on root: SCNNode) {
        if root.childNode(withName: "htDVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRecipeBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVESoil(on root: SCNNode) {
        if root.childNode(withName: "htDVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRecipeBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVECloth(on root: SCNNode) {
        if root.childNode(withName: "htDVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRecipeBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVEBase(on root: SCNNode) {
        if root.childNode(withName: "htDVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRecipeBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRecipeBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRecipeBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
