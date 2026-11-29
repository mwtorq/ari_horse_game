import SceneKit
import UIKit

/// Soft HT SoftBonesetBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBnbBlooms(on: root)
        addBnbStems(on: root)
        addBnbLeaves(on: root)
        addBnbBees(on: root)
        addBnbDew(on: root)
        addBnbGrass(on: root)
        addBnbButterfly(on: root)
        addBnbStone(on: root)
        addBnbSoil(on: root)
        addBnbCloth(on: root)
        addBnbBase(on: root)
        addBnbShadow(on: root)
        polishSoftBonesetBloomMaterials(on: root)
    }

    private static func addBnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnbStems(on root: SCNNode) {
        if root.childNode(withName: "htBnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBnbBees(on root: SCNNode) {
        if root.childNode(withName: "htBnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnbDew(on root: SCNNode) {
        if root.childNode(withName: "htBnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnbStone(on root: SCNNode) {
        if root.childNode(withName: "htBnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnbBase(on root: SCNNode) {
        if root.childNode(withName: "htBnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
