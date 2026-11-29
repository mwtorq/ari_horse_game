import SceneKit
import UIKit

/// Soft HT SoftGayfeatherBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGayfeatherBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addGfbBlooms(on: root)
        addGfbStems(on: root)
        addGfbLeaves(on: root)
        addGfbBees(on: root)
        addGfbDew(on: root)
        addGfbGrass(on: root)
        addGfbButterfly(on: root)
        addGfbStone(on: root)
        addGfbSoil(on: root)
        addGfbCloth(on: root)
        addGfbBase(on: root)
        addGfbShadow(on: root)
        polishSoftGayfeatherBloomMaterials(on: root)
    }

    private static func addGfbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGfbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGayfeatherBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfbStems(on root: SCNNode) {
        if root.childNode(withName: "htGfbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGayfeatherBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGfbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGayfeatherBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGfbBees(on root: SCNNode) {
        if root.childNode(withName: "htGfbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGayfeatherBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfbDew(on root: SCNNode) {
        if root.childNode(withName: "htGfbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGayfeatherBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGfbGrass(on root: SCNNode) {
        if root.childNode(withName: "htGfbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGayfeatherBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGfbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGfbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGayfeatherBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfbStone(on root: SCNNode) {
        if root.childNode(withName: "htGfbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGayfeatherBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfbSoil(on root: SCNNode) {
        if root.childNode(withName: "htGfbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfbCloth(on root: SCNNode) {
        if root.childNode(withName: "htGfbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfbBase(on root: SCNNode) {
        if root.childNode(withName: "htGfbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfbShadow(on root: SCNNode) {
        if root.childNode(withName: "htGfbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGayfeatherBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
