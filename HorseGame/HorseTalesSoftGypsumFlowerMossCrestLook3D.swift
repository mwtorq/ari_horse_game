import SceneKit
import UIKit

/// Soft HT SoftGypsumFlowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGypsumFlowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPgyBlooms(on: root)
        addPgyStems(on: root)
        addPgyLeaves(on: root)
        addPgyBees(on: root)
        addPgyDew(on: root)
        addPgyGrass(on: root)
        addPgyButterfly(on: root)
        addPgyStone(on: root)
        addPgySoil(on: root)
        addPgyCloth(on: root)
        addPgyBase(on: root)
        addPgyShadow(on: root)
        polishSoftGypsumFlowerMossCrestMaterials(on: root)
    }

    private static func addPgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGypsumFlowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgyStems(on root: SCNNode) {
        if root.childNode(withName: "htPgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGypsumFlowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGypsumFlowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgyBees(on root: SCNNode) {
        if root.childNode(withName: "htPgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGypsumFlowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgyDew(on root: SCNNode) {
        if root.childNode(withName: "htPgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGypsumFlowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGypsumFlowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGypsumFlowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgyStone(on root: SCNNode) {
        if root.childNode(withName: "htPgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGypsumFlowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgySoil(on root: SCNNode) {
        if root.childNode(withName: "htPgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGypsumFlowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGypsumFlowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgyBase(on root: SCNNode) {
        if root.childNode(withName: "htPgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGypsumFlowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGypsumFlowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGypsumFlowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
