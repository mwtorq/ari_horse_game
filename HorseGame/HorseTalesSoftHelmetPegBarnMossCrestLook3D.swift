import SceneKit
import UIKit

/// Soft HT SoftHelmetPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDEBlooms(on: root)
        addIDEStems(on: root)
        addIDELeaves(on: root)
        addIDEBees(on: root)
        addIDEDew(on: root)
        addIDEGrass(on: root)
        addIDEButterfly(on: root)
        addIDEStone(on: root)
        addIDESoil(on: root)
        addIDECloth(on: root)
        addIDEBase(on: root)
        addIDEShadow(on: root)
        polishSoftHelmetPegBarnMossCrestMaterials(on: root)
    }

    private static func addIDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDEStems(on root: SCNNode) {
        if root.childNode(withName: "htIDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDEBees(on root: SCNNode) {
        if root.childNode(withName: "htIDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDEDew(on root: SCNNode) {
        if root.childNode(withName: "htIDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDEStone(on root: SCNNode) {
        if root.childNode(withName: "htIDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDESoil(on root: SCNNode) {
        if root.childNode(withName: "htIDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDECloth(on root: SCNNode) {
        if root.childNode(withName: "htIDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDEBase(on root: SCNNode) {
        if root.childNode(withName: "htIDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
