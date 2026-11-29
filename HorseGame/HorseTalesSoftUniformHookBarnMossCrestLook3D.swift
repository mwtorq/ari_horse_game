import SceneKit
import UIKit

/// Soft HT SoftUniformHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUniformHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGEBlooms(on: root)
        addGGEStems(on: root)
        addGGELeaves(on: root)
        addGGEBees(on: root)
        addGGEDew(on: root)
        addGGEGrass(on: root)
        addGGEButterfly(on: root)
        addGGEStone(on: root)
        addGGESoil(on: root)
        addGGECloth(on: root)
        addGGEBase(on: root)
        addGGEShadow(on: root)
        polishSoftUniformHookBarnMossCrestMaterials(on: root)
    }

    private static func addGGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUniformHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGEStems(on root: SCNNode) {
        if root.childNode(withName: "htGGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUniformHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUniformHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGEBees(on root: SCNNode) {
        if root.childNode(withName: "htGGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUniformHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGEDew(on root: SCNNode) {
        if root.childNode(withName: "htGGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUniformHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUniformHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUniformHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGEStone(on root: SCNNode) {
        if root.childNode(withName: "htGGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUniformHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGESoil(on root: SCNNode) {
        if root.childNode(withName: "htGGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUniformHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGECloth(on root: SCNNode) {
        if root.childNode(withName: "htGGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUniformHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGEBase(on root: SCNNode) {
        if root.childNode(withName: "htGGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUniformHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUniformHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUniformHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
