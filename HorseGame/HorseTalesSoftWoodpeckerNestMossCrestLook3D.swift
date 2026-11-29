import SceneKit
import UIKit

/// Soft HT SoftWoodpeckerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodpeckerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRYBlooms(on: root)
        addDRYStems(on: root)
        addDRYLeaves(on: root)
        addDRYBees(on: root)
        addDRYDew(on: root)
        addDRYGrass(on: root)
        addDRYButterfly(on: root)
        addDRYStone(on: root)
        addDRYSoil(on: root)
        addDRYCloth(on: root)
        addDRYBase(on: root)
        addDRYShadow(on: root)
        polishSoftWoodpeckerNestMossCrestMaterials(on: root)
    }

    private static func addDRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodpeckerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRYStems(on root: SCNNode) {
        if root.childNode(withName: "htDRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodpeckerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodpeckerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRYBees(on root: SCNNode) {
        if root.childNode(withName: "htDRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodpeckerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRYDew(on root: SCNNode) {
        if root.childNode(withName: "htDRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodpeckerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodpeckerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodpeckerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRYStone(on root: SCNNode) {
        if root.childNode(withName: "htDRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodpeckerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodpeckerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodpeckerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRYBase(on root: SCNNode) {
        if root.childNode(withName: "htDRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodpeckerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodpeckerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodpeckerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
