import SceneKit
import UIKit

/// Soft HT SoftCommonMilkweedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonMilkweedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCmxBlooms(on: root)
        addCmxStems(on: root)
        addCmxLeaves(on: root)
        addCmxBees(on: root)
        addCmxDew(on: root)
        addCmxGrass(on: root)
        addCmxButterfly(on: root)
        addCmxStone(on: root)
        addCmxSoil(on: root)
        addCmxCloth(on: root)
        addCmxBase(on: root)
        addCmxShadow(on: root)
        polishSoftCommonMilkweedStemMaterials(on: root)
    }

    private static func addCmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonMilkweedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmxStems(on root: SCNNode) {
        if root.childNode(withName: "htCmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonMilkweedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonMilkweedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmxBees(on root: SCNNode) {
        if root.childNode(withName: "htCmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonMilkweedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmxDew(on root: SCNNode) {
        if root.childNode(withName: "htCmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonMilkweedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonMilkweedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonMilkweedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmxStone(on root: SCNNode) {
        if root.childNode(withName: "htCmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonMilkweedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmxBase(on root: SCNNode) {
        if root.childNode(withName: "htCmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonMilkweedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
