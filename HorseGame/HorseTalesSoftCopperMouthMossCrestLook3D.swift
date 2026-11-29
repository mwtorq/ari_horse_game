import SceneKit
import UIKit

/// Soft HT SoftCopperMouthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCopperMouthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXEBlooms(on: root)
        addAXEStems(on: root)
        addAXELeaves(on: root)
        addAXEBees(on: root)
        addAXEDew(on: root)
        addAXEGrass(on: root)
        addAXEButterfly(on: root)
        addAXEStone(on: root)
        addAXESoil(on: root)
        addAXECloth(on: root)
        addAXEBase(on: root)
        addAXEShadow(on: root)
        polishSoftCopperMouthMossCrestMaterials(on: root)
    }

    private static func addAXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCopperMouthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXEStems(on root: SCNNode) {
        if root.childNode(withName: "htAXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCopperMouthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCopperMouthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXEBees(on root: SCNNode) {
        if root.childNode(withName: "htAXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCopperMouthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXEDew(on root: SCNNode) {
        if root.childNode(withName: "htAXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCopperMouthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCopperMouthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCopperMouthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXEStone(on root: SCNNode) {
        if root.childNode(withName: "htAXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCopperMouthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXESoil(on root: SCNNode) {
        if root.childNode(withName: "htAXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCopperMouthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXECloth(on root: SCNNode) {
        if root.childNode(withName: "htAXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCopperMouthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXEBase(on root: SCNNode) {
        if root.childNode(withName: "htAXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCopperMouthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCopperMouthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCopperMouthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
