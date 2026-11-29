import SceneKit
import UIKit

/// Soft HT SoftConeflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addCfwBlooms(on: root)
        addCfwStems(on: root)
        addCfwLeaves(on: root)
        addCfwBees(on: root)
        addCfwDew(on: root)
        addCfwGrass(on: root)
        addCfwButterfly(on: root)
        addCfwStone(on: root)
        addCfwSoil(on: root)
        addCfwCloth(on: root)
        addCfwBase(on: root)
        addCfwShadow(on: root)
        polishSoftConeflowerMaterials(on: root)
    }

    private static func addCfwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfwStems(on root: SCNNode) {
        if root.childNode(withName: "htCfwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfwBees(on root: SCNNode) {
        if root.childNode(withName: "htCfwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfwDew(on root: SCNNode) {
        if root.childNode(withName: "htCfwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfwStone(on root: SCNNode) {
        if root.childNode(withName: "htCfwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfwBase(on root: SCNNode) {
        if root.childNode(withName: "htCfwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConeflowerShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
