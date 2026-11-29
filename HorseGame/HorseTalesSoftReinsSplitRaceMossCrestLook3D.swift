import SceneKit
import UIKit

/// Soft HT SoftReinsSplitRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsSplitRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMHBlooms(on: root)
        addGMHStems(on: root)
        addGMHLeaves(on: root)
        addGMHBees(on: root)
        addGMHDew(on: root)
        addGMHGrass(on: root)
        addGMHButterfly(on: root)
        addGMHStone(on: root)
        addGMHSoil(on: root)
        addGMHCloth(on: root)
        addGMHBase(on: root)
        addGMHShadow(on: root)
        polishSoftReinsSplitRaceMossCrestMaterials(on: root)
    }

    private static func addGMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsSplitRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMHStems(on root: SCNNode) {
        if root.childNode(withName: "htGMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsSplitRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsSplitRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMHBees(on root: SCNNode) {
        if root.childNode(withName: "htGMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsSplitRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMHDew(on root: SCNNode) {
        if root.childNode(withName: "htGMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsSplitRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsSplitRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsSplitRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMHStone(on root: SCNNode) {
        if root.childNode(withName: "htGMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsSplitRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinsSplitRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinsSplitRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMHBase(on root: SCNNode) {
        if root.childNode(withName: "htGMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinsSplitRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinsSplitRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsSplitRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
