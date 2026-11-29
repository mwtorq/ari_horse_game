import SceneKit
import UIKit

/// Soft HT SoftDiamondDustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondDustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVyiBlooms(on: root)
        addVyiStems(on: root)
        addVyiLeaves(on: root)
        addVyiBees(on: root)
        addVyiDew(on: root)
        addVyiGrass(on: root)
        addVyiButterfly(on: root)
        addVyiStone(on: root)
        addVyiSoil(on: root)
        addVyiCloth(on: root)
        addVyiBase(on: root)
        addVyiShadow(on: root)
        polishSoftDiamondDustMossCrestMaterials(on: root)
    }

    private static func addVyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondDustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyiStems(on root: SCNNode) {
        if root.childNode(withName: "htVyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondDustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondDustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVyiBees(on root: SCNNode) {
        if root.childNode(withName: "htVyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondDustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyiDew(on root: SCNNode) {
        if root.childNode(withName: "htVyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondDustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondDustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondDustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyiStone(on root: SCNNode) {
        if root.childNode(withName: "htVyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondDustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondDustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondDustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyiBase(on root: SCNNode) {
        if root.childNode(withName: "htVyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondDustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondDustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondDustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
