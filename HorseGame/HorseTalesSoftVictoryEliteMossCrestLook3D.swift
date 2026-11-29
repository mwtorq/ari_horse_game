import SceneKit
import UIKit

/// Soft HT SoftVictoryEliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVictoryEliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHHBlooms(on: root)
        addCHHStems(on: root)
        addCHHLeaves(on: root)
        addCHHBees(on: root)
        addCHHDew(on: root)
        addCHHGrass(on: root)
        addCHHButterfly(on: root)
        addCHHStone(on: root)
        addCHHSoil(on: root)
        addCHHCloth(on: root)
        addCHHBase(on: root)
        addCHHShadow(on: root)
        polishSoftVictoryEliteMossCrestMaterials(on: root)
    }

    private static func addCHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVictoryEliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHHStems(on root: SCNNode) {
        if root.childNode(withName: "htCHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVictoryEliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVictoryEliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHHBees(on root: SCNNode) {
        if root.childNode(withName: "htCHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVictoryEliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHHDew(on root: SCNNode) {
        if root.childNode(withName: "htCHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVictoryEliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVictoryEliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVictoryEliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHHStone(on root: SCNNode) {
        if root.childNode(withName: "htCHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVictoryEliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVictoryEliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVictoryEliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHHBase(on root: SCNNode) {
        if root.childNode(withName: "htCHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVictoryEliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVictoryEliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVictoryEliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
