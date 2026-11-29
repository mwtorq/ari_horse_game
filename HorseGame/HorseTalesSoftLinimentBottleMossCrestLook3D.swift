import SceneKit
import UIKit

/// Soft HT SoftLinimentBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinimentBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCHBlooms(on: root)
        addBCHStems(on: root)
        addBCHLeaves(on: root)
        addBCHBees(on: root)
        addBCHDew(on: root)
        addBCHGrass(on: root)
        addBCHButterfly(on: root)
        addBCHStone(on: root)
        addBCHSoil(on: root)
        addBCHCloth(on: root)
        addBCHBase(on: root)
        addBCHShadow(on: root)
        polishSoftLinimentBottleMossCrestMaterials(on: root)
    }

    private static func addBCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinimentBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCHStems(on root: SCNNode) {
        if root.childNode(withName: "htBCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinimentBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinimentBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCHBees(on root: SCNNode) {
        if root.childNode(withName: "htBCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinimentBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCHDew(on root: SCNNode) {
        if root.childNode(withName: "htBCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinimentBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinimentBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinimentBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCHStone(on root: SCNNode) {
        if root.childNode(withName: "htBCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinimentBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLinimentBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLinimentBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCHBase(on root: SCNNode) {
        if root.childNode(withName: "htBCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLinimentBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLinimentBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinimentBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
