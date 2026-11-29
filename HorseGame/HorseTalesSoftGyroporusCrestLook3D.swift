import SceneKit
import UIKit

/// Soft HT SoftGyroporusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGyroporusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGyrBlooms(on: root)
        addGyrStems(on: root)
        addGyrLeaves(on: root)
        addGyrBees(on: root)
        addGyrDew(on: root)
        addGyrGrass(on: root)
        addGyrButterfly(on: root)
        addGyrStone(on: root)
        addGyrSoil(on: root)
        addGyrCloth(on: root)
        addGyrBase(on: root)
        addGyrShadow(on: root)
        polishSoftGyroporusCrestMaterials(on: root)
    }

    private static func addGyrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGyrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGyroporusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyrStems(on root: SCNNode) {
        if root.childNode(withName: "htGyrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGyroporusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGyrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGyrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGyroporusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGyrBees(on root: SCNNode) {
        if root.childNode(withName: "htGyrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGyroporusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyrDew(on root: SCNNode) {
        if root.childNode(withName: "htGyrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGyroporusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGyrGrass(on root: SCNNode) {
        if root.childNode(withName: "htGyrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGyroporusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGyrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGyrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGyroporusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyrStone(on root: SCNNode) {
        if root.childNode(withName: "htGyrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGyroporusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGyrSoil(on root: SCNNode) {
        if root.childNode(withName: "htGyrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyroporusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyrCloth(on root: SCNNode) {
        if root.childNode(withName: "htGyrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyroporusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyrBase(on root: SCNNode) {
        if root.childNode(withName: "htGyrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyroporusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyrShadow(on root: SCNNode) {
        if root.childNode(withName: "htGyrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyroporusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGyroporusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
