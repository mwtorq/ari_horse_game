import SceneKit
import UIKit

/// Soft HT SoftSweetCorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetCornLook3D {

    static func applyAll(on root: SCNNode) {
        addSwcBlooms(on: root)
        addSwcStems(on: root)
        addSwcLeaves(on: root)
        addSwcBees(on: root)
        addSwcDew(on: root)
        addSwcGrass(on: root)
        addSwcButterfly(on: root)
        addSwcStone(on: root)
        addSwcSoil(on: root)
        addSwcCloth(on: root)
        addSwcBase(on: root)
        addSwcShadow(on: root)
        polishSoftSweetCornMaterials(on: root)
    }

    private static func addSwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetCornBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwcStems(on root: SCNNode) {
        if root.childNode(withName: "htSwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetCornStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetCornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwcBees(on root: SCNNode) {
        if root.childNode(withName: "htSwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetCornBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwcDew(on root: SCNNode) {
        if root.childNode(withName: "htSwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetCornDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetCornGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetCornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwcStone(on root: SCNNode) {
        if root.childNode(withName: "htSwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetCornStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetCornSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetCornCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwcBase(on root: SCNNode) {
        if root.childNode(withName: "htSwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetCornBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSweetCornShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetCornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
