import SceneKit
import UIKit

/// Soft HT SoftManureAeratorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureAeratorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYBBlooms(on: root)
        addGYBStems(on: root)
        addGYBLeaves(on: root)
        addGYBBees(on: root)
        addGYBDew(on: root)
        addGYBGrass(on: root)
        addGYBButterfly(on: root)
        addGYBStone(on: root)
        addGYBSoil(on: root)
        addGYBCloth(on: root)
        addGYBBase(on: root)
        addGYBShadow(on: root)
        polishSoftManureAeratorMossCrestMaterials(on: root)
    }

    private static func addGYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureAeratorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYBStems(on root: SCNNode) {
        if root.childNode(withName: "htGYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureAeratorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureAeratorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYBBees(on root: SCNNode) {
        if root.childNode(withName: "htGYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureAeratorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYBDew(on root: SCNNode) {
        if root.childNode(withName: "htGYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureAeratorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureAeratorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureAeratorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYBStone(on root: SCNNode) {
        if root.childNode(withName: "htGYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureAeratorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureAeratorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureAeratorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYBBase(on root: SCNNode) {
        if root.childNode(withName: "htGYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureAeratorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureAeratorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureAeratorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
