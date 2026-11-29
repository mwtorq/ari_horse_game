import SceneKit
import UIKit

/// Soft HT SoftWaterTeeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTeeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXEBlooms(on: root)
        addGXEStems(on: root)
        addGXELeaves(on: root)
        addGXEBees(on: root)
        addGXEDew(on: root)
        addGXEGrass(on: root)
        addGXEButterfly(on: root)
        addGXEStone(on: root)
        addGXESoil(on: root)
        addGXECloth(on: root)
        addGXEBase(on: root)
        addGXEShadow(on: root)
        polishSoftWaterTeeBarnMossCrestMaterials(on: root)
    }

    private static func addGXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTeeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXEStems(on root: SCNNode) {
        if root.childNode(withName: "htGXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTeeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTeeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXEBees(on root: SCNNode) {
        if root.childNode(withName: "htGXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTeeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXEDew(on root: SCNNode) {
        if root.childNode(withName: "htGXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTeeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTeeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTeeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXEStone(on root: SCNNode) {
        if root.childNode(withName: "htGXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTeeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXESoil(on root: SCNNode) {
        if root.childNode(withName: "htGXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterTeeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXECloth(on root: SCNNode) {
        if root.childNode(withName: "htGXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterTeeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXEBase(on root: SCNNode) {
        if root.childNode(withName: "htGXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterTeeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterTeeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTeeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
