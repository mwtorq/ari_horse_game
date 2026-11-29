import SceneKit
import UIKit

/// Soft HT SoftPaintboxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintboxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWkiBlooms(on: root)
        addWkiStems(on: root)
        addWkiLeaves(on: root)
        addWkiBees(on: root)
        addWkiDew(on: root)
        addWkiGrass(on: root)
        addWkiButterfly(on: root)
        addWkiStone(on: root)
        addWkiSoil(on: root)
        addWkiCloth(on: root)
        addWkiBase(on: root)
        addWkiShadow(on: root)
        polishSoftPaintboxMossCrestMaterials(on: root)
    }

    private static func addWkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintboxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkiStems(on root: SCNNode) {
        if root.childNode(withName: "htWkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintboxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintboxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWkiBees(on root: SCNNode) {
        if root.childNode(withName: "htWkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintboxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkiDew(on root: SCNNode) {
        if root.childNode(withName: "htWkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintboxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintboxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintboxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkiStone(on root: SCNNode) {
        if root.childNode(withName: "htWkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintboxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintboxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintboxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkiBase(on root: SCNNode) {
        if root.childNode(withName: "htWkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintboxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintboxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintboxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
