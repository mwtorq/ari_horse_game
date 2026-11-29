import SceneKit
import UIKit

/// Soft HT SoftSplitPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplitPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABYBlooms(on: root)
        addABYStems(on: root)
        addABYLeaves(on: root)
        addABYBees(on: root)
        addABYDew(on: root)
        addABYGrass(on: root)
        addABYButterfly(on: root)
        addABYStone(on: root)
        addABYSoil(on: root)
        addABYCloth(on: root)
        addABYBase(on: root)
        addABYShadow(on: root)
        polishSoftSplitPeaMossCrestMaterials(on: root)
    }

    private static func addABYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplitPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABYStems(on root: SCNNode) {
        if root.childNode(withName: "htABYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplitPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplitPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABYBees(on root: SCNNode) {
        if root.childNode(withName: "htABYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplitPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABYDew(on root: SCNNode) {
        if root.childNode(withName: "htABYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplitPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABYGrass(on root: SCNNode) {
        if root.childNode(withName: "htABYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplitPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplitPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABYStone(on root: SCNNode) {
        if root.childNode(withName: "htABYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplitPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABYSoil(on root: SCNNode) {
        if root.childNode(withName: "htABYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplitPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABYCloth(on root: SCNNode) {
        if root.childNode(withName: "htABYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplitPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABYBase(on root: SCNNode) {
        if root.childNode(withName: "htABYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplitPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABYShadow(on root: SCNNode) {
        if root.childNode(withName: "htABYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplitPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplitPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
