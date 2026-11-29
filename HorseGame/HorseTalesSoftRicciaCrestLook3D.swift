import SceneKit
import UIKit

/// Soft HT SoftRicciaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRicciaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAaaBlooms(on: root)
        addAaaStems(on: root)
        addAaaLeaves(on: root)
        addAaaBees(on: root)
        addAaaDew(on: root)
        addAaaGrass(on: root)
        addAaaButterfly(on: root)
        addAaaStone(on: root)
        addAaaSoil(on: root)
        addAaaCloth(on: root)
        addAaaBase(on: root)
        addAaaShadow(on: root)
        polishSoftRicciaCrestMaterials(on: root)
    }

    private static func addAaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRicciaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaaStems(on root: SCNNode) {
        if root.childNode(withName: "htAaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRicciaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRicciaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAaaBees(on root: SCNNode) {
        if root.childNode(withName: "htAaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRicciaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaaDew(on root: SCNNode) {
        if root.childNode(withName: "htAaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRicciaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htAaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRicciaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRicciaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAaaStone(on root: SCNNode) {
        if root.childNode(withName: "htAaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRicciaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htAaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRicciaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htAaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRicciaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaaBase(on root: SCNNode) {
        if root.childNode(withName: "htAaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRicciaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htAaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAaaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRicciaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRicciaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
