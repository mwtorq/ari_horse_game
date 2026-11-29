import SceneKit
import UIKit

/// Soft HT SoftDryBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQqiBlooms(on: root)
        addQqiStems(on: root)
        addQqiLeaves(on: root)
        addQqiBees(on: root)
        addQqiDew(on: root)
        addQqiGrass(on: root)
        addQqiButterfly(on: root)
        addQqiStone(on: root)
        addQqiSoil(on: root)
        addQqiCloth(on: root)
        addQqiBase(on: root)
        addQqiShadow(on: root)
        polishSoftDryBagMossCrestMaterials(on: root)
    }

    private static func addQqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqiStems(on root: SCNNode) {
        if root.childNode(withName: "htQqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQqiBees(on root: SCNNode) {
        if root.childNode(withName: "htQqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqiDew(on root: SCNNode) {
        if root.childNode(withName: "htQqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqiStone(on root: SCNNode) {
        if root.childNode(withName: "htQqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqiBase(on root: SCNNode) {
        if root.childNode(withName: "htQqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
