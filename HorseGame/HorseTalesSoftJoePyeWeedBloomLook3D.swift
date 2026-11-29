import SceneKit
import UIKit

/// Soft HT SoftJoePyeWeedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeWeedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addJpbBlooms(on: root)
        addJpbStems(on: root)
        addJpbLeaves(on: root)
        addJpbBees(on: root)
        addJpbDew(on: root)
        addJpbGrass(on: root)
        addJpbButterfly(on: root)
        addJpbStone(on: root)
        addJpbSoil(on: root)
        addJpbCloth(on: root)
        addJpbBase(on: root)
        addJpbShadow(on: root)
        polishSoftJoePyeWeedBloomMaterials(on: root)
    }

    private static func addJpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeWeedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpbStems(on root: SCNNode) {
        if root.childNode(withName: "htJpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeWeedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeWeedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpbBees(on root: SCNNode) {
        if root.childNode(withName: "htJpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeWeedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpbDew(on root: SCNNode) {
        if root.childNode(withName: "htJpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeWeedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeWeedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeWeedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpbStone(on root: SCNNode) {
        if root.childNode(withName: "htJpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeWeedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htJpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpbBase(on root: SCNNode) {
        if root.childNode(withName: "htJpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeWeedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeWeedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
