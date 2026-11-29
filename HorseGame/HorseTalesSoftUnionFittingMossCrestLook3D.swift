import SceneKit
import UIKit

/// Soft HT SoftUnionFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnionFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSNBlooms(on: root)
        addCSNStems(on: root)
        addCSNLeaves(on: root)
        addCSNBees(on: root)
        addCSNDew(on: root)
        addCSNGrass(on: root)
        addCSNButterfly(on: root)
        addCSNStone(on: root)
        addCSNSoil(on: root)
        addCSNCloth(on: root)
        addCSNBase(on: root)
        addCSNShadow(on: root)
        polishSoftUnionFittingMossCrestMaterials(on: root)
    }

    private static func addCSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnionFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSNStems(on root: SCNNode) {
        if root.childNode(withName: "htCSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnionFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnionFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSNBees(on root: SCNNode) {
        if root.childNode(withName: "htCSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnionFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSNDew(on root: SCNNode) {
        if root.childNode(withName: "htCSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnionFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnionFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnionFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSNStone(on root: SCNNode) {
        if root.childNode(withName: "htCSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnionFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUnionFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUnionFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSNBase(on root: SCNNode) {
        if root.childNode(withName: "htCSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUnionFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUnionFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnionFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
