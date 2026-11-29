import SceneKit
import UIKit

/// Soft HT SoftCactusBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCactusBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQNBlooms(on: root)
        addAQNStems(on: root)
        addAQNLeaves(on: root)
        addAQNBees(on: root)
        addAQNDew(on: root)
        addAQNGrass(on: root)
        addAQNButterfly(on: root)
        addAQNStone(on: root)
        addAQNSoil(on: root)
        addAQNCloth(on: root)
        addAQNBase(on: root)
        addAQNShadow(on: root)
        polishSoftCactusBedMossCrestMaterials(on: root)
    }

    private static func addAQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCactusBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQNStems(on root: SCNNode) {
        if root.childNode(withName: "htAQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCactusBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCactusBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQNBees(on root: SCNNode) {
        if root.childNode(withName: "htAQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCactusBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQNDew(on root: SCNNode) {
        if root.childNode(withName: "htAQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCactusBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCactusBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCactusBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQNStone(on root: SCNNode) {
        if root.childNode(withName: "htAQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCactusBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCactusBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCactusBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQNBase(on root: SCNNode) {
        if root.childNode(withName: "htAQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCactusBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCactusBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCactusBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
