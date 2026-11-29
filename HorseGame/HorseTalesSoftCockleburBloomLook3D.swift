import SceneKit
import UIKit

/// Soft HT SoftCockleburBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCockleburBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCkxBlooms(on: root)
        addCkxStems(on: root)
        addCkxLeaves(on: root)
        addCkxBees(on: root)
        addCkxDew(on: root)
        addCkxGrass(on: root)
        addCkxButterfly(on: root)
        addCkxStone(on: root)
        addCkxSoil(on: root)
        addCkxCloth(on: root)
        addCkxBase(on: root)
        addCkxShadow(on: root)
        polishSoftCockleburBloomMaterials(on: root)
    }

    private static func addCkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCockleburBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkxStems(on root: SCNNode) {
        if root.childNode(withName: "htCkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCockleburBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCockleburBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkxBees(on root: SCNNode) {
        if root.childNode(withName: "htCkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCockleburBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkxDew(on root: SCNNode) {
        if root.childNode(withName: "htCkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCockleburBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCockleburBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCockleburBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkxStone(on root: SCNNode) {
        if root.childNode(withName: "htCkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCockleburBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkxBase(on root: SCNNode) {
        if root.childNode(withName: "htCkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCockleburBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
