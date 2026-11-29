import SceneKit
import UIKit

/// Soft HT SoftSwampMilkweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwampMilkweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSwxBlooms(on: root)
        addSwxStems(on: root)
        addSwxLeaves(on: root)
        addSwxBees(on: root)
        addSwxDew(on: root)
        addSwxGrass(on: root)
        addSwxButterfly(on: root)
        addSwxStone(on: root)
        addSwxSoil(on: root)
        addSwxCloth(on: root)
        addSwxBase(on: root)
        addSwxShadow(on: root)
        polishSoftSwampMilkweedBloomMaterials(on: root)
    }

    private static func addSwxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwampMilkweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwxStems(on root: SCNNode) {
        if root.childNode(withName: "htSwxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwampMilkweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwampMilkweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwxBees(on root: SCNNode) {
        if root.childNode(withName: "htSwxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwampMilkweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwxDew(on root: SCNNode) {
        if root.childNode(withName: "htSwxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwampMilkweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwampMilkweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwampMilkweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwxStone(on root: SCNNode) {
        if root.childNode(withName: "htSwxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwampMilkweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwxBase(on root: SCNNode) {
        if root.childNode(withName: "htSwxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwampMilkweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
