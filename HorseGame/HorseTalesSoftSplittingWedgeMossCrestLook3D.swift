import SceneKit
import UIKit

/// Soft HT SoftSplittingWedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplittingWedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKNBlooms(on: root)
        addDKNStems(on: root)
        addDKNLeaves(on: root)
        addDKNBees(on: root)
        addDKNDew(on: root)
        addDKNGrass(on: root)
        addDKNButterfly(on: root)
        addDKNStone(on: root)
        addDKNSoil(on: root)
        addDKNCloth(on: root)
        addDKNBase(on: root)
        addDKNShadow(on: root)
        polishSoftSplittingWedgeMossCrestMaterials(on: root)
    }

    private static func addDKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplittingWedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKNStems(on root: SCNNode) {
        if root.childNode(withName: "htDKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplittingWedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplittingWedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKNBees(on root: SCNNode) {
        if root.childNode(withName: "htDKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplittingWedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKNDew(on root: SCNNode) {
        if root.childNode(withName: "htDKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplittingWedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplittingWedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplittingWedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKNStone(on root: SCNNode) {
        if root.childNode(withName: "htDKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplittingWedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplittingWedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplittingWedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKNBase(on root: SCNNode) {
        if root.childNode(withName: "htDKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplittingWedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplittingWedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplittingWedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
