import SceneKit
import UIKit

/// Soft HT SoftWhiffletreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiffletreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWBBlooms(on: root)
        addBWBStems(on: root)
        addBWBLeaves(on: root)
        addBWBBees(on: root)
        addBWBDew(on: root)
        addBWBGrass(on: root)
        addBWBButterfly(on: root)
        addBWBStone(on: root)
        addBWBSoil(on: root)
        addBWBCloth(on: root)
        addBWBBase(on: root)
        addBWBShadow(on: root)
        polishSoftWhiffletreeMossCrestMaterials(on: root)
    }

    private static func addBWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiffletreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWBStems(on root: SCNNode) {
        if root.childNode(withName: "htBWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiffletreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiffletreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWBBees(on root: SCNNode) {
        if root.childNode(withName: "htBWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiffletreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWBDew(on root: SCNNode) {
        if root.childNode(withName: "htBWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiffletreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiffletreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiffletreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWBStone(on root: SCNNode) {
        if root.childNode(withName: "htBWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiffletreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiffletreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiffletreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWBBase(on root: SCNNode) {
        if root.childNode(withName: "htBWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiffletreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiffletreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiffletreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
