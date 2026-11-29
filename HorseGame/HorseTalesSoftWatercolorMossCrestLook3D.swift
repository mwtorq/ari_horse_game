import SceneKit
import UIKit

/// Soft HT SoftWatercolorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatercolorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVkiBlooms(on: root)
        addVkiStems(on: root)
        addVkiLeaves(on: root)
        addVkiBees(on: root)
        addVkiDew(on: root)
        addVkiGrass(on: root)
        addVkiButterfly(on: root)
        addVkiStone(on: root)
        addVkiSoil(on: root)
        addVkiCloth(on: root)
        addVkiBase(on: root)
        addVkiShadow(on: root)
        polishSoftWatercolorMossCrestMaterials(on: root)
    }

    private static func addVkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatercolorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkiStems(on root: SCNNode) {
        if root.childNode(withName: "htVkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatercolorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatercolorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVkiBees(on root: SCNNode) {
        if root.childNode(withName: "htVkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatercolorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkiDew(on root: SCNNode) {
        if root.childNode(withName: "htVkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatercolorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatercolorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatercolorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkiStone(on root: SCNNode) {
        if root.childNode(withName: "htVkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatercolorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatercolorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatercolorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkiBase(on root: SCNNode) {
        if root.childNode(withName: "htVkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatercolorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatercolorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatercolorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
