import SceneKit
import UIKit

/// Soft HT SoftSummerHazeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerHazeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNatBlooms(on: root)
        addNatStems(on: root)
        addNatLeaves(on: root)
        addNatBees(on: root)
        addNatDew(on: root)
        addNatGrass(on: root)
        addNatButterfly(on: root)
        addNatStone(on: root)
        addNatSoil(on: root)
        addNatCloth(on: root)
        addNatBase(on: root)
        addNatShadow(on: root)
        polishSoftSummerHazeMossCrestMaterials(on: root)
    }

    private static func addNatBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNatBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerHazeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNatStems(on root: SCNNode) {
        if root.childNode(withName: "htNatStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerHazeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNatLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNatLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerHazeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNatBees(on root: SCNNode) {
        if root.childNode(withName: "htNatBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerHazeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNatDew(on root: SCNNode) {
        if root.childNode(withName: "htNatDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerHazeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNatGrass(on root: SCNNode) {
        if root.childNode(withName: "htNatGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerHazeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNatButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNatButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerHazeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNatStone(on root: SCNNode) {
        if root.childNode(withName: "htNatStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerHazeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNatSoil(on root: SCNNode) {
        if root.childNode(withName: "htNatSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerHazeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNatCloth(on root: SCNNode) {
        if root.childNode(withName: "htNatCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerHazeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNatBase(on root: SCNNode) {
        if root.childNode(withName: "htNatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerHazeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNatShadow(on root: SCNNode) {
        if root.childNode(withName: "htNatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNatShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerHazeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerHazeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
