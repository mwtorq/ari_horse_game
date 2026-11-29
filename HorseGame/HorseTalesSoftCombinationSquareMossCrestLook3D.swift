import SceneKit
import UIKit

/// Soft HT SoftCombinationSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombinationSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYVBlooms(on: root)
        addCYVStems(on: root)
        addCYVLeaves(on: root)
        addCYVBees(on: root)
        addCYVDew(on: root)
        addCYVGrass(on: root)
        addCYVButterfly(on: root)
        addCYVStone(on: root)
        addCYVSoil(on: root)
        addCYVCloth(on: root)
        addCYVBase(on: root)
        addCYVShadow(on: root)
        polishSoftCombinationSquareMossCrestMaterials(on: root)
    }

    private static func addCYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombinationSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYVStems(on root: SCNNode) {
        if root.childNode(withName: "htCYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombinationSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombinationSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYVBees(on root: SCNNode) {
        if root.childNode(withName: "htCYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombinationSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYVDew(on root: SCNNode) {
        if root.childNode(withName: "htCYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombinationSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombinationSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombinationSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYVStone(on root: SCNNode) {
        if root.childNode(withName: "htCYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombinationSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCombinationSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCombinationSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYVBase(on root: SCNNode) {
        if root.childNode(withName: "htCYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCombinationSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCombinationSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombinationSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
