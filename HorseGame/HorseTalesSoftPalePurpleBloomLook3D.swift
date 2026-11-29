import SceneKit
import UIKit

/// Soft HT SoftPalePurpleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalePurpleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPpbBlooms(on: root)
        addPpbStems(on: root)
        addPpbLeaves(on: root)
        addPpbBees(on: root)
        addPpbDew(on: root)
        addPpbGrass(on: root)
        addPpbButterfly(on: root)
        addPpbStone(on: root)
        addPpbSoil(on: root)
        addPpbCloth(on: root)
        addPpbBase(on: root)
        addPpbShadow(on: root)
        polishSoftPalePurpleBloomMaterials(on: root)
    }

    private static func addPpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalePurpleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpbStems(on root: SCNNode) {
        if root.childNode(withName: "htPpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalePurpleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalePurpleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpbBees(on root: SCNNode) {
        if root.childNode(withName: "htPpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalePurpleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpbDew(on root: SCNNode) {
        if root.childNode(withName: "htPpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalePurpleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalePurpleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalePurpleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpbStone(on root: SCNNode) {
        if root.childNode(withName: "htPpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalePurpleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpbBase(on root: SCNNode) {
        if root.childNode(withName: "htPpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalePurpleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
