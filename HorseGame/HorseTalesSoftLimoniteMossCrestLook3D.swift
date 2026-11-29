import SceneKit
import UIKit

/// Soft HT SoftLimoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNqiBlooms(on: root)
        addNqiStems(on: root)
        addNqiLeaves(on: root)
        addNqiBees(on: root)
        addNqiDew(on: root)
        addNqiGrass(on: root)
        addNqiButterfly(on: root)
        addNqiStone(on: root)
        addNqiSoil(on: root)
        addNqiCloth(on: root)
        addNqiBase(on: root)
        addNqiShadow(on: root)
        polishSoftLimoniteMossCrestMaterials(on: root)
    }

    private static func addNqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqiStems(on root: SCNNode) {
        if root.childNode(withName: "htNqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNqiBees(on root: SCNNode) {
        if root.childNode(withName: "htNqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqiDew(on root: SCNNode) {
        if root.childNode(withName: "htNqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqiStone(on root: SCNNode) {
        if root.childNode(withName: "htNqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqiBase(on root: SCNNode) {
        if root.childNode(withName: "htNqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
