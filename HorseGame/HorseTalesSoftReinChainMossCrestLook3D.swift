import SceneKit
import UIKit

/// Soft HT SoftReinChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUEBlooms(on: root)
        addHUEStems(on: root)
        addHUELeaves(on: root)
        addHUEBees(on: root)
        addHUEDew(on: root)
        addHUEGrass(on: root)
        addHUEButterfly(on: root)
        addHUEStone(on: root)
        addHUESoil(on: root)
        addHUECloth(on: root)
        addHUEBase(on: root)
        addHUEShadow(on: root)
        polishSoftReinChainMossCrestMaterials(on: root)
    }

    private static func addHUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUEStems(on root: SCNNode) {
        if root.childNode(withName: "htHUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUEBees(on root: SCNNode) {
        if root.childNode(withName: "htHUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUEDew(on root: SCNNode) {
        if root.childNode(withName: "htHUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUEStone(on root: SCNNode) {
        if root.childNode(withName: "htHUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUESoil(on root: SCNNode) {
        if root.childNode(withName: "htHUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUECloth(on root: SCNNode) {
        if root.childNode(withName: "htHUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUEBase(on root: SCNNode) {
        if root.childNode(withName: "htHUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
