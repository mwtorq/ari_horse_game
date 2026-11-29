import SceneKit
import UIKit

/// Soft HT SoftStibniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStibniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFqiBlooms(on: root)
        addFqiStems(on: root)
        addFqiLeaves(on: root)
        addFqiBees(on: root)
        addFqiDew(on: root)
        addFqiGrass(on: root)
        addFqiButterfly(on: root)
        addFqiStone(on: root)
        addFqiSoil(on: root)
        addFqiCloth(on: root)
        addFqiBase(on: root)
        addFqiShadow(on: root)
        polishSoftStibniteMossCrestMaterials(on: root)
    }

    private static func addFqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStibniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFqiStems(on root: SCNNode) {
        if root.childNode(withName: "htFqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStibniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStibniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFqiBees(on root: SCNNode) {
        if root.childNode(withName: "htFqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStibniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFqiDew(on root: SCNNode) {
        if root.childNode(withName: "htFqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStibniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStibniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStibniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFqiStone(on root: SCNNode) {
        if root.childNode(withName: "htFqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStibniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStibniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStibniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFqiBase(on root: SCNNode) {
        if root.childNode(withName: "htFqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStibniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFqiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStibniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStibniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
