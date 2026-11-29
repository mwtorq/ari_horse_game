import SceneKit
import UIKit

/// Soft HT SoftMetronomeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetronomeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPkuBlooms(on: root)
        addPkuStems(on: root)
        addPkuLeaves(on: root)
        addPkuBees(on: root)
        addPkuDew(on: root)
        addPkuGrass(on: root)
        addPkuButterfly(on: root)
        addPkuStone(on: root)
        addPkuSoil(on: root)
        addPkuCloth(on: root)
        addPkuBase(on: root)
        addPkuShadow(on: root)
        polishSoftMetronomeMossCrestMaterials(on: root)
    }

    private static func addPkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetronomeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkuStems(on root: SCNNode) {
        if root.childNode(withName: "htPkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetronomeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetronomeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPkuBees(on root: SCNNode) {
        if root.childNode(withName: "htPkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetronomeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkuDew(on root: SCNNode) {
        if root.childNode(withName: "htPkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetronomeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htPkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetronomeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetronomeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkuStone(on root: SCNNode) {
        if root.childNode(withName: "htPkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetronomeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htPkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMetronomeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htPkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMetronomeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkuBase(on root: SCNNode) {
        if root.childNode(withName: "htPkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMetronomeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htPkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMetronomeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetronomeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
