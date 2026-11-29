import SceneKit
import UIKit

/// Soft HT SoftWaterBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWqiBlooms(on: root)
        addWqiStems(on: root)
        addWqiLeaves(on: root)
        addWqiBees(on: root)
        addWqiDew(on: root)
        addWqiGrass(on: root)
        addWqiButterfly(on: root)
        addWqiStone(on: root)
        addWqiSoil(on: root)
        addWqiCloth(on: root)
        addWqiBase(on: root)
        addWqiShadow(on: root)
        polishSoftWaterBottleMossCrestMaterials(on: root)
    }

    private static func addWqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqiStems(on root: SCNNode) {
        if root.childNode(withName: "htWqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWqiBees(on root: SCNNode) {
        if root.childNode(withName: "htWqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqiDew(on root: SCNNode) {
        if root.childNode(withName: "htWqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqiStone(on root: SCNNode) {
        if root.childNode(withName: "htWqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqiBase(on root: SCNNode) {
        if root.childNode(withName: "htWqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
