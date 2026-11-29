import SceneKit
import UIKit

/// Soft HT SoftCommonMilkweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonMilkweedLook3D {

    static func applyAll(on root: SCNNode) {
        addCmwBlooms(on: root)
        addCmwStems(on: root)
        addCmwLeaves(on: root)
        addCmwBees(on: root)
        addCmwDew(on: root)
        addCmwGrass(on: root)
        addCmwButterfly(on: root)
        addCmwStone(on: root)
        addCmwSoil(on: root)
        addCmwCloth(on: root)
        addCmwBase(on: root)
        addCmwShadow(on: root)
        polishSoftCommonMilkweedMaterials(on: root)
    }

    private static func addCmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonMilkweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmwStems(on root: SCNNode) {
        if root.childNode(withName: "htCmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonMilkweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonMilkweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmwBees(on root: SCNNode) {
        if root.childNode(withName: "htCmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonMilkweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmwDew(on root: SCNNode) {
        if root.childNode(withName: "htCmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonMilkweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonMilkweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonMilkweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmwStone(on root: SCNNode) {
        if root.childNode(withName: "htCmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonMilkweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCommonMilkweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCommonMilkweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmwBase(on root: SCNNode) {
        if root.childNode(withName: "htCmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCommonMilkweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCommonMilkweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonMilkweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
