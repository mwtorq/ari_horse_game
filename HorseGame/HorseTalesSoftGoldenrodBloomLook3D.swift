import SceneKit
import UIKit

/// Soft HT SoftGoldenrodBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addGrbBlooms(on: root)
        addGrbStems(on: root)
        addGrbLeaves(on: root)
        addGrbBees(on: root)
        addGrbDew(on: root)
        addGrbGrass(on: root)
        addGrbButterfly(on: root)
        addGrbStone(on: root)
        addGrbSoil(on: root)
        addGrbCloth(on: root)
        addGrbBase(on: root)
        addGrbShadow(on: root)
        polishSoftGoldenrodBloomMaterials(on: root)
    }

    private static func addGrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrbStems(on root: SCNNode) {
        if root.childNode(withName: "htGrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrbBees(on root: SCNNode) {
        if root.childNode(withName: "htGrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrbDew(on root: SCNNode) {
        if root.childNode(withName: "htGrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrbStone(on root: SCNNode) {
        if root.childNode(withName: "htGrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrbBase(on root: SCNNode) {
        if root.childNode(withName: "htGrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
