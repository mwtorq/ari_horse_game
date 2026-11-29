import SceneKit
import UIKit

/// Soft HT SoftPennyroyalLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyroyalLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPylBlooms(on: root)
        addPylStems(on: root)
        addPylLeaves(on: root)
        addPylBees(on: root)
        addPylDew(on: root)
        addPylGrass(on: root)
        addPylButterfly(on: root)
        addPylStone(on: root)
        addPylSoil(on: root)
        addPylCloth(on: root)
        addPylBase(on: root)
        addPylShadow(on: root)
        polishSoftPennyroyalLeafMaterials(on: root)
    }

    private static func addPylBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPylBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyroyalLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPylStems(on root: SCNNode) {
        if root.childNode(withName: "htPylStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyroyalLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPylLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPylLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyroyalLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPylBees(on root: SCNNode) {
        if root.childNode(withName: "htPylBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyroyalLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPylDew(on root: SCNNode) {
        if root.childNode(withName: "htPylDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyroyalLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPylGrass(on root: SCNNode) {
        if root.childNode(withName: "htPylGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyroyalLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPylButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPylButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyroyalLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPylStone(on root: SCNNode) {
        if root.childNode(withName: "htPylStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyroyalLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPylSoil(on root: SCNNode) {
        if root.childNode(withName: "htPylSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPylCloth(on root: SCNNode) {
        if root.childNode(withName: "htPylCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPylBase(on root: SCNNode) {
        if root.childNode(withName: "htPylBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPylShadow(on root: SCNNode) {
        if root.childNode(withName: "htPylShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPylShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyroyalLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
