import SceneKit
import UIKit

/// Soft HT SoftPennyroyal accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyroyalLook3D {

    static func applyAll(on root: SCNNode) {
        addPnyBlooms(on: root)
        addPnyStems(on: root)
        addPnyLeaves(on: root)
        addPnyBees(on: root)
        addPnyDew(on: root)
        addPnyGrass(on: root)
        addPnyButterfly(on: root)
        addPnyStone(on: root)
        addPnySoil(on: root)
        addPnyCloth(on: root)
        addPnyBase(on: root)
        addPnyShadow(on: root)
        polishSoftPennyroyalMaterials(on: root)
    }

    private static func addPnyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPnyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyroyalBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnyStems(on root: SCNNode) {
        if root.childNode(withName: "htPnyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyroyalStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPnyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyroyalLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPnyBees(on root: SCNNode) {
        if root.childNode(withName: "htPnyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyroyalBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnyDew(on root: SCNNode) {
        if root.childNode(withName: "htPnyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyroyalDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPnyGrass(on root: SCNNode) {
        if root.childNode(withName: "htPnyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyroyalGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPnyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPnyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyroyalButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnyStone(on root: SCNNode) {
        if root.childNode(withName: "htPnyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyroyalStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnySoil(on root: SCNNode) {
        if root.childNode(withName: "htPnySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnyCloth(on root: SCNNode) {
        if root.childNode(withName: "htPnyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnyBase(on root: SCNNode) {
        if root.childNode(withName: "htPnyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnyShadow(on root: SCNNode) {
        if root.childNode(withName: "htPnyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyroyalMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
