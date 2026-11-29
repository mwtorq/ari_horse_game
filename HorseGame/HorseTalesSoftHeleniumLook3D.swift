import SceneKit
import UIKit

/// Soft HT SoftHelenium accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeleniumLook3D {

    static func applyAll(on root: SCNNode) {
        addHlnBlooms(on: root)
        addHlnStems(on: root)
        addHlnLeaves(on: root)
        addHlnBees(on: root)
        addHlnDew(on: root)
        addHlnGrass(on: root)
        addHlnButterfly(on: root)
        addHlnStone(on: root)
        addHlnSoil(on: root)
        addHlnCloth(on: root)
        addHlnBase(on: root)
        addHlnShadow(on: root)
        polishSoftHeleniumMaterials(on: root)
    }

    private static func addHlnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHlnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeleniumBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlnStems(on root: SCNNode) {
        if root.childNode(withName: "htHlnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeleniumStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHlnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeleniumLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHlnBees(on root: SCNNode) {
        if root.childNode(withName: "htHlnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeleniumBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlnDew(on root: SCNNode) {
        if root.childNode(withName: "htHlnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeleniumDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHlnGrass(on root: SCNNode) {
        if root.childNode(withName: "htHlnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeleniumGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHlnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHlnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeleniumButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlnStone(on root: SCNNode) {
        if root.childNode(withName: "htHlnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeleniumStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlnSoil(on root: SCNNode) {
        if root.childNode(withName: "htHlnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeleniumSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlnCloth(on root: SCNNode) {
        if root.childNode(withName: "htHlnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeleniumCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlnBase(on root: SCNNode) {
        if root.childNode(withName: "htHlnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeleniumBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlnShadow(on root: SCNNode) {
        if root.childNode(withName: "htHlnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeleniumShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeleniumMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
