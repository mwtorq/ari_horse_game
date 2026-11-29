import SceneKit
import UIKit

/// Soft HT SoftCookPotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCookPotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUqiBlooms(on: root)
        addUqiStems(on: root)
        addUqiLeaves(on: root)
        addUqiBees(on: root)
        addUqiDew(on: root)
        addUqiGrass(on: root)
        addUqiButterfly(on: root)
        addUqiStone(on: root)
        addUqiSoil(on: root)
        addUqiCloth(on: root)
        addUqiBase(on: root)
        addUqiShadow(on: root)
        polishSoftCookPotMossCrestMaterials(on: root)
    }

    private static func addUqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCookPotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqiStems(on root: SCNNode) {
        if root.childNode(withName: "htUqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCookPotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCookPotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUqiBees(on root: SCNNode) {
        if root.childNode(withName: "htUqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCookPotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqiDew(on root: SCNNode) {
        if root.childNode(withName: "htUqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCookPotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCookPotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCookPotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqiStone(on root: SCNNode) {
        if root.childNode(withName: "htUqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCookPotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCookPotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCookPotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqiBase(on root: SCNNode) {
        if root.childNode(withName: "htUqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCookPotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCookPotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCookPotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
