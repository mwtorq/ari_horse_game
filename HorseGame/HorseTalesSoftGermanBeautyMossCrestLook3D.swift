import SceneKit
import UIKit

/// Soft HT SoftGermanBeautyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGermanBeautyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPQBlooms(on: root)
        addBPQStems(on: root)
        addBPQLeaves(on: root)
        addBPQBees(on: root)
        addBPQDew(on: root)
        addBPQGrass(on: root)
        addBPQButterfly(on: root)
        addBPQStone(on: root)
        addBPQSoil(on: root)
        addBPQCloth(on: root)
        addBPQBase(on: root)
        addBPQShadow(on: root)
        polishSoftGermanBeautyMossCrestMaterials(on: root)
    }

    private static func addBPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGermanBeautyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPQStems(on root: SCNNode) {
        if root.childNode(withName: "htBPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGermanBeautyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGermanBeautyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPQBees(on root: SCNNode) {
        if root.childNode(withName: "htBPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGermanBeautyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPQDew(on root: SCNNode) {
        if root.childNode(withName: "htBPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGermanBeautyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGermanBeautyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGermanBeautyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPQStone(on root: SCNNode) {
        if root.childNode(withName: "htBPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGermanBeautyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGermanBeautyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGermanBeautyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPQBase(on root: SCNNode) {
        if root.childNode(withName: "htBPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGermanBeautyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGermanBeautyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGermanBeautyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
