import SceneKit
import UIKit

/// Soft HT SoftCannelliniMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCannelliniMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABMBlooms(on: root)
        addABMStems(on: root)
        addABMLeaves(on: root)
        addABMBees(on: root)
        addABMDew(on: root)
        addABMGrass(on: root)
        addABMButterfly(on: root)
        addABMStone(on: root)
        addABMSoil(on: root)
        addABMCloth(on: root)
        addABMBase(on: root)
        addABMShadow(on: root)
        polishSoftCannelliniMossCrestMaterials(on: root)
    }

    private static func addABMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCannelliniMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABMStems(on root: SCNNode) {
        if root.childNode(withName: "htABMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCannelliniMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCannelliniMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABMBees(on root: SCNNode) {
        if root.childNode(withName: "htABMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCannelliniMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABMDew(on root: SCNNode) {
        if root.childNode(withName: "htABMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCannelliniMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABMGrass(on root: SCNNode) {
        if root.childNode(withName: "htABMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCannelliniMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCannelliniMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABMStone(on root: SCNNode) {
        if root.childNode(withName: "htABMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCannelliniMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABMSoil(on root: SCNNode) {
        if root.childNode(withName: "htABMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCannelliniMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABMCloth(on root: SCNNode) {
        if root.childNode(withName: "htABMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCannelliniMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABMBase(on root: SCNNode) {
        if root.childNode(withName: "htABMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCannelliniMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABMShadow(on root: SCNNode) {
        if root.childNode(withName: "htABMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCannelliniMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCannelliniMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
