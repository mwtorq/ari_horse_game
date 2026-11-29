import SceneKit
import UIKit

/// Soft HT SoftPaletteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaletteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZkiBlooms(on: root)
        addZkiStems(on: root)
        addZkiLeaves(on: root)
        addZkiBees(on: root)
        addZkiDew(on: root)
        addZkiGrass(on: root)
        addZkiButterfly(on: root)
        addZkiStone(on: root)
        addZkiSoil(on: root)
        addZkiCloth(on: root)
        addZkiBase(on: root)
        addZkiShadow(on: root)
        polishSoftPaletteMossCrestMaterials(on: root)
    }

    private static func addZkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaletteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkiStems(on root: SCNNode) {
        if root.childNode(withName: "htZkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaletteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaletteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZkiBees(on root: SCNNode) {
        if root.childNode(withName: "htZkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaletteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkiDew(on root: SCNNode) {
        if root.childNode(withName: "htZkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaletteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaletteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaletteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkiStone(on root: SCNNode) {
        if root.childNode(withName: "htZkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaletteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaletteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaletteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkiBase(on root: SCNNode) {
        if root.childNode(withName: "htZkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaletteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaletteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaletteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
