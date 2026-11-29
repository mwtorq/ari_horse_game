import SceneKit
import UIKit

/// Soft HT SoftCassiteriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCassiteriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIqiBlooms(on: root)
        addIqiStems(on: root)
        addIqiLeaves(on: root)
        addIqiBees(on: root)
        addIqiDew(on: root)
        addIqiGrass(on: root)
        addIqiButterfly(on: root)
        addIqiStone(on: root)
        addIqiSoil(on: root)
        addIqiCloth(on: root)
        addIqiBase(on: root)
        addIqiShadow(on: root)
        polishSoftCassiteriteMossCrestMaterials(on: root)
    }

    private static func addIqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCassiteriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIqiStems(on root: SCNNode) {
        if root.childNode(withName: "htIqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCassiteriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCassiteriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIqiBees(on root: SCNNode) {
        if root.childNode(withName: "htIqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCassiteriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIqiDew(on root: SCNNode) {
        if root.childNode(withName: "htIqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCassiteriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCassiteriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCassiteriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIqiStone(on root: SCNNode) {
        if root.childNode(withName: "htIqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCassiteriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCassiteriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCassiteriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIqiBase(on root: SCNNode) {
        if root.childNode(withName: "htIqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCassiteriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIqiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCassiteriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCassiteriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
