import SceneKit
import UIKit

/// Soft HT SoftPennyroyalStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyroyalStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPysBlooms(on: root)
        addPysStems(on: root)
        addPysLeaves(on: root)
        addPysBees(on: root)
        addPysDew(on: root)
        addPysGrass(on: root)
        addPysButterfly(on: root)
        addPysStone(on: root)
        addPysSoil(on: root)
        addPysCloth(on: root)
        addPysBase(on: root)
        addPysShadow(on: root)
        polishSoftPennyroyalStemMaterials(on: root)
    }

    private static func addPysBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPysBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyroyalStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPysStems(on root: SCNNode) {
        if root.childNode(withName: "htPysStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyroyalStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPysLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPysLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyroyalStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPysBees(on root: SCNNode) {
        if root.childNode(withName: "htPysBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyroyalStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPysDew(on root: SCNNode) {
        if root.childNode(withName: "htPysDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyroyalStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPysGrass(on root: SCNNode) {
        if root.childNode(withName: "htPysGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyroyalStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPysButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPysButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyroyalStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPysStone(on root: SCNNode) {
        if root.childNode(withName: "htPysStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyroyalStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPysSoil(on root: SCNNode) {
        if root.childNode(withName: "htPysSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPysCloth(on root: SCNNode) {
        if root.childNode(withName: "htPysCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPysBase(on root: SCNNode) {
        if root.childNode(withName: "htPysBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPysShadow(on root: SCNNode) {
        if root.childNode(withName: "htPysShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPysShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyroyalStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
