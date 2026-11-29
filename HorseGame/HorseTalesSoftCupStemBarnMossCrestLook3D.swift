import SceneKit
import UIKit

/// Soft HT SoftCupStemBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupStemBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDHBlooms(on: root)
        addJDHStems(on: root)
        addJDHLeaves(on: root)
        addJDHBees(on: root)
        addJDHDew(on: root)
        addJDHGrass(on: root)
        addJDHButterfly(on: root)
        addJDHStone(on: root)
        addJDHSoil(on: root)
        addJDHCloth(on: root)
        addJDHBase(on: root)
        addJDHShadow(on: root)
        polishSoftCupStemBarnMossCrestMaterials(on: root)
    }

    private static func addJDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupStemBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDHStems(on root: SCNNode) {
        if root.childNode(withName: "htJDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupStemBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupStemBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDHBees(on root: SCNNode) {
        if root.childNode(withName: "htJDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupStemBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDHDew(on root: SCNNode) {
        if root.childNode(withName: "htJDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupStemBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupStemBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupStemBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDHStone(on root: SCNNode) {
        if root.childNode(withName: "htJDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupStemBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupStemBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupStemBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDHBase(on root: SCNNode) {
        if root.childNode(withName: "htJDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupStemBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupStemBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupStemBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
