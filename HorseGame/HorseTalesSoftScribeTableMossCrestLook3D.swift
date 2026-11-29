import SceneKit
import UIKit

/// Soft HT SoftScribeTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScribeTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZNBlooms(on: root)
        addAZNStems(on: root)
        addAZNLeaves(on: root)
        addAZNBees(on: root)
        addAZNDew(on: root)
        addAZNGrass(on: root)
        addAZNButterfly(on: root)
        addAZNStone(on: root)
        addAZNSoil(on: root)
        addAZNCloth(on: root)
        addAZNBase(on: root)
        addAZNShadow(on: root)
        polishSoftScribeTableMossCrestMaterials(on: root)
    }

    private static func addAZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScribeTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZNStems(on root: SCNNode) {
        if root.childNode(withName: "htAZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScribeTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScribeTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZNBees(on root: SCNNode) {
        if root.childNode(withName: "htAZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScribeTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZNDew(on root: SCNNode) {
        if root.childNode(withName: "htAZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScribeTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScribeTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScribeTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZNStone(on root: SCNNode) {
        if root.childNode(withName: "htAZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScribeTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScribeTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScribeTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZNBase(on root: SCNNode) {
        if root.childNode(withName: "htAZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScribeTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScribeTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScribeTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
