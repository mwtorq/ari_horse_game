import SceneKit
import UIKit

/// Soft HT SoftMolybdeniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMolybdeniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGqiBlooms(on: root)
        addGqiStems(on: root)
        addGqiLeaves(on: root)
        addGqiBees(on: root)
        addGqiDew(on: root)
        addGqiGrass(on: root)
        addGqiButterfly(on: root)
        addGqiStone(on: root)
        addGqiSoil(on: root)
        addGqiCloth(on: root)
        addGqiBase(on: root)
        addGqiShadow(on: root)
        polishSoftMolybdeniteMossCrestMaterials(on: root)
    }

    private static func addGqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMolybdeniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGqiStems(on root: SCNNode) {
        if root.childNode(withName: "htGqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMolybdeniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMolybdeniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGqiBees(on root: SCNNode) {
        if root.childNode(withName: "htGqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMolybdeniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGqiDew(on root: SCNNode) {
        if root.childNode(withName: "htGqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMolybdeniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMolybdeniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMolybdeniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGqiStone(on root: SCNNode) {
        if root.childNode(withName: "htGqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMolybdeniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolybdeniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolybdeniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGqiBase(on root: SCNNode) {
        if root.childNode(withName: "htGqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolybdeniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGqiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolybdeniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMolybdeniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
