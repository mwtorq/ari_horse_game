import SceneKit
import UIKit

/// Soft HT SoftTansyBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTansyBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addTnbBlooms(on: root)
        addTnbStems(on: root)
        addTnbLeaves(on: root)
        addTnbBees(on: root)
        addTnbDew(on: root)
        addTnbGrass(on: root)
        addTnbButterfly(on: root)
        addTnbStone(on: root)
        addTnbSoil(on: root)
        addTnbCloth(on: root)
        addTnbBase(on: root)
        addTnbShadow(on: root)
        polishSoftTansyBloomMaterials(on: root)
    }

    private static func addTnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTansyBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnbStems(on root: SCNNode) {
        if root.childNode(withName: "htTnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTansyBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTansyBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnbBees(on root: SCNNode) {
        if root.childNode(withName: "htTnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTansyBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnbDew(on root: SCNNode) {
        if root.childNode(withName: "htTnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTansyBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTansyBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTansyBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnbStone(on root: SCNNode) {
        if root.childNode(withName: "htTnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTansyBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnbBase(on root: SCNNode) {
        if root.childNode(withName: "htTnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTansyBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
