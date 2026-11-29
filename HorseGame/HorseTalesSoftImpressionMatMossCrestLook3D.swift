import SceneKit
import UIKit

/// Soft HT SoftImpressionMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpressionMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJHBlooms(on: root)
        addCJHStems(on: root)
        addCJHLeaves(on: root)
        addCJHBees(on: root)
        addCJHDew(on: root)
        addCJHGrass(on: root)
        addCJHButterfly(on: root)
        addCJHStone(on: root)
        addCJHSoil(on: root)
        addCJHCloth(on: root)
        addCJHBase(on: root)
        addCJHShadow(on: root)
        polishSoftImpressionMatMossCrestMaterials(on: root)
    }

    private static func addCJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpressionMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJHStems(on root: SCNNode) {
        if root.childNode(withName: "htCJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpressionMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpressionMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJHBees(on root: SCNNode) {
        if root.childNode(withName: "htCJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpressionMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJHDew(on root: SCNNode) {
        if root.childNode(withName: "htCJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpressionMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpressionMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpressionMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJHStone(on root: SCNNode) {
        if root.childNode(withName: "htCJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpressionMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softImpressionMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softImpressionMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJHBase(on root: SCNNode) {
        if root.childNode(withName: "htCJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softImpressionMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softImpressionMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpressionMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
