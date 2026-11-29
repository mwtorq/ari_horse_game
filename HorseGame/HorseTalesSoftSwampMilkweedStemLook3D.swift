import SceneKit
import UIKit

/// Soft HT SoftSwampMilkweedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwampMilkweedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addSmxBlooms(on: root)
        addSmxStems(on: root)
        addSmxLeaves(on: root)
        addSmxBees(on: root)
        addSmxDew(on: root)
        addSmxGrass(on: root)
        addSmxButterfly(on: root)
        addSmxStone(on: root)
        addSmxSoil(on: root)
        addSmxCloth(on: root)
        addSmxBase(on: root)
        addSmxShadow(on: root)
        polishSoftSwampMilkweedStemMaterials(on: root)
    }

    private static func addSmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwampMilkweedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmxStems(on root: SCNNode) {
        if root.childNode(withName: "htSmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwampMilkweedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwampMilkweedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmxBees(on root: SCNNode) {
        if root.childNode(withName: "htSmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwampMilkweedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmxDew(on root: SCNNode) {
        if root.childNode(withName: "htSmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwampMilkweedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwampMilkweedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwampMilkweedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmxStone(on root: SCNNode) {
        if root.childNode(withName: "htSmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwampMilkweedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmxBase(on root: SCNNode) {
        if root.childNode(withName: "htSmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwampMilkweedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
