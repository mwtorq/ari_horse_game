import SceneKit
import UIKit

/// Soft HT SoftCetrariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCetrariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGaiBlooms(on: root)
        addGaiStems(on: root)
        addGaiLeaves(on: root)
        addGaiBees(on: root)
        addGaiDew(on: root)
        addGaiGrass(on: root)
        addGaiButterfly(on: root)
        addGaiStone(on: root)
        addGaiSoil(on: root)
        addGaiCloth(on: root)
        addGaiBase(on: root)
        addGaiShadow(on: root)
        polishSoftCetrariaCrestMaterials(on: root)
    }

    private static func addGaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCetrariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaiStems(on root: SCNNode) {
        if root.childNode(withName: "htGaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCetrariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCetrariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGaiBees(on root: SCNNode) {
        if root.childNode(withName: "htGaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCetrariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaiDew(on root: SCNNode) {
        if root.childNode(withName: "htGaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCetrariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCetrariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCetrariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaiStone(on root: SCNNode) {
        if root.childNode(withName: "htGaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCetrariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCetrariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCetrariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaiBase(on root: SCNNode) {
        if root.childNode(withName: "htGaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCetrariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCetrariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCetrariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
