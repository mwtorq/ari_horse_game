import SceneKit
import UIKit

/// Soft HT SoftEpoxyPrimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEpoxyPrimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPBBlooms(on: root)
        addEPBStems(on: root)
        addEPBLeaves(on: root)
        addEPBBees(on: root)
        addEPBDew(on: root)
        addEPBGrass(on: root)
        addEPBButterfly(on: root)
        addEPBStone(on: root)
        addEPBSoil(on: root)
        addEPBCloth(on: root)
        addEPBBase(on: root)
        addEPBShadow(on: root)
        polishSoftEpoxyPrimerMossCrestMaterials(on: root)
    }

    private static func addEPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEpoxyPrimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPBStems(on root: SCNNode) {
        if root.childNode(withName: "htEPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEpoxyPrimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEpoxyPrimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPBBees(on root: SCNNode) {
        if root.childNode(withName: "htEPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEpoxyPrimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPBDew(on root: SCNNode) {
        if root.childNode(withName: "htEPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEpoxyPrimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEpoxyPrimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEpoxyPrimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPBStone(on root: SCNNode) {
        if root.childNode(withName: "htEPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEpoxyPrimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEpoxyPrimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEpoxyPrimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPBBase(on root: SCNNode) {
        if root.childNode(withName: "htEPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEpoxyPrimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEpoxyPrimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEpoxyPrimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
