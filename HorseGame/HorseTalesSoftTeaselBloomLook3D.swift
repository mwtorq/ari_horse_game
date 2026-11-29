import SceneKit
import UIKit

/// Soft HT SoftTeaselBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaselBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addTebBlooms(on: root)
        addTebStems(on: root)
        addTebLeaves(on: root)
        addTebBees(on: root)
        addTebDew(on: root)
        addTebGrass(on: root)
        addTebButterfly(on: root)
        addTebStone(on: root)
        addTebSoil(on: root)
        addTebCloth(on: root)
        addTebBase(on: root)
        addTebShadow(on: root)
        polishSoftTeaselBloomMaterials(on: root)
    }

    private static func addTebBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTebBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaselBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTebStems(on root: SCNNode) {
        if root.childNode(withName: "htTebStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaselBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTebLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTebLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaselBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTebBees(on root: SCNNode) {
        if root.childNode(withName: "htTebBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaselBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTebDew(on root: SCNNode) {
        if root.childNode(withName: "htTebDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaselBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTebGrass(on root: SCNNode) {
        if root.childNode(withName: "htTebGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaselBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTebButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTebButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaselBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTebStone(on root: SCNNode) {
        if root.childNode(withName: "htTebStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaselBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTebSoil(on root: SCNNode) {
        if root.childNode(withName: "htTebSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTebCloth(on root: SCNNode) {
        if root.childNode(withName: "htTebCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTebBase(on root: SCNNode) {
        if root.childNode(withName: "htTebBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTebShadow(on root: SCNNode) {
        if root.childNode(withName: "htTebShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTebShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTeaselBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaselBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
