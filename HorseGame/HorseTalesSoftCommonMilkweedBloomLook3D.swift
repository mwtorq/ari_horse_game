import SceneKit
import UIKit

/// Soft HT SoftCommonMilkweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonMilkweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCmbBlooms(on: root)
        addCmbStems(on: root)
        addCmbLeaves(on: root)
        addCmbBees(on: root)
        addCmbDew(on: root)
        addCmbGrass(on: root)
        addCmbButterfly(on: root)
        addCmbStone(on: root)
        addCmbSoil(on: root)
        addCmbCloth(on: root)
        addCmbBase(on: root)
        addCmbShadow(on: root)
        polishSoftCommonMilkweedBloomMaterials(on: root)
    }

    private static func addCmbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonMilkweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmbStems(on root: SCNNode) {
        if root.childNode(withName: "htCmbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonMilkweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonMilkweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmbBees(on root: SCNNode) {
        if root.childNode(withName: "htCmbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonMilkweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmbDew(on root: SCNNode) {
        if root.childNode(withName: "htCmbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonMilkweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonMilkweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonMilkweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmbStone(on root: SCNNode) {
        if root.childNode(withName: "htCmbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonMilkweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmbBase(on root: SCNNode) {
        if root.childNode(withName: "htCmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonMilkweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
