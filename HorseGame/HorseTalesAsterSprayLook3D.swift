import SceneKit
import UIKit

/// Soft HT AsterSpray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAsterSprayLook3D {

    static func applyAll(on root: SCNNode) {
        addAspBlooms(on: root)
        addAspStems(on: root)
        addAspLeaves(on: root)
        addAspBees(on: root)
        addAspDew(on: root)
        addAspGrass(on: root)
        addAspButterfly(on: root)
        addAspStone(on: root)
        addAspSoil(on: root)
        addAspCloth(on: root)
        addAspBase(on: root)
        addAspShadow(on: root)
        polishAsterSprayMaterials(on: root)
    }

    private static func addAspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.asterSprayBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.16, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAspStems(on root: SCNNode) {
        if root.childNode(withName: "htAspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.asterSprayStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.08, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.asterSprayLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6000000000000001 + Float(i) * 0.12, 0.19, p.z + -0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAspBees(on root: SCNNode) {
        if root.childNode(withName: "htAspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.asterSprayBee(index: i)
            b.position = SCNVector3(p.x + -0.45000000000000007 + Float(i) * 0.12, 0.26, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAspDew(on root: SCNNode) {
        if root.childNode(withName: "htAspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.asterSprayDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.09, p.z + -0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAspGrass(on root: SCNNode) {
        if root.childNode(withName: "htAspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.asterSprayGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.18, p.z + -0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.asterSprayButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.32, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAspStone(on root: SCNNode) {
        if root.childNode(withName: "htAspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.asterSprayStone(index: i)
            st.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.18, 0.05, p.z + -0.15)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAspSoil(on root: SCNNode) {
        if root.childNode(withName: "htAspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.asterSpraySoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + -0.25)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addAspCloth(on root: SCNNode) {
        if root.childNode(withName: "htAspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.asterSprayCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + -0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAspBase(on root: SCNNode) {
        if root.childNode(withName: "htAspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.asterSprayBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + -0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAspShadow(on root: SCNNode) {
        if root.childNode(withName: "htAspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAspShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.asterSprayShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + -0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAsterSprayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
