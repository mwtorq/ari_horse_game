import SceneKit
import UIKit

/// Soft HT SoftBasmatiRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasmatiRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFEBlooms(on: root)
        addAFEStems(on: root)
        addAFELeaves(on: root)
        addAFEBees(on: root)
        addAFEDew(on: root)
        addAFEGrass(on: root)
        addAFEButterfly(on: root)
        addAFEStone(on: root)
        addAFESoil(on: root)
        addAFECloth(on: root)
        addAFEBase(on: root)
        addAFEShadow(on: root)
        polishSoftBasmatiRowMossCrestMaterials(on: root)
    }

    private static func addAFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasmatiRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFEStems(on root: SCNNode) {
        if root.childNode(withName: "htAFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasmatiRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasmatiRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFEBees(on root: SCNNode) {
        if root.childNode(withName: "htAFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasmatiRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFEDew(on root: SCNNode) {
        if root.childNode(withName: "htAFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasmatiRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasmatiRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasmatiRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFEStone(on root: SCNNode) {
        if root.childNode(withName: "htAFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasmatiRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFESoil(on root: SCNNode) {
        if root.childNode(withName: "htAFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBasmatiRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFECloth(on root: SCNNode) {
        if root.childNode(withName: "htAFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBasmatiRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFEBase(on root: SCNNode) {
        if root.childNode(withName: "htAFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBasmatiRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBasmatiRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasmatiRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
