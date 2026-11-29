import SceneKit
import UIKit

/// Soft HT SoftChalcopyriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalcopyriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAqiBlooms(on: root)
        addAqiStems(on: root)
        addAqiLeaves(on: root)
        addAqiBees(on: root)
        addAqiDew(on: root)
        addAqiGrass(on: root)
        addAqiButterfly(on: root)
        addAqiStone(on: root)
        addAqiSoil(on: root)
        addAqiCloth(on: root)
        addAqiBase(on: root)
        addAqiShadow(on: root)
        polishSoftChalcopyriteMossCrestMaterials(on: root)
    }

    private static func addAqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalcopyriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqiStems(on root: SCNNode) {
        if root.childNode(withName: "htAqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalcopyriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalcopyriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAqiBees(on root: SCNNode) {
        if root.childNode(withName: "htAqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalcopyriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqiDew(on root: SCNNode) {
        if root.childNode(withName: "htAqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalcopyriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalcopyriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalcopyriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqiStone(on root: SCNNode) {
        if root.childNode(withName: "htAqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalcopyriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalcopyriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalcopyriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqiBase(on root: SCNNode) {
        if root.childNode(withName: "htAqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalcopyriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalcopyriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalcopyriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
