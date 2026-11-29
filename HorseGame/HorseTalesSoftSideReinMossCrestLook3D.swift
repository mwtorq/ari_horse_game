import SceneKit
import UIKit

/// Soft HT SoftSideReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVVBlooms(on: root)
        addAVVStems(on: root)
        addAVVLeaves(on: root)
        addAVVBees(on: root)
        addAVVDew(on: root)
        addAVVGrass(on: root)
        addAVVButterfly(on: root)
        addAVVStone(on: root)
        addAVVSoil(on: root)
        addAVVCloth(on: root)
        addAVVBase(on: root)
        addAVVShadow(on: root)
        polishSoftSideReinMossCrestMaterials(on: root)
    }

    private static func addAVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVVStems(on root: SCNNode) {
        if root.childNode(withName: "htAVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVVBees(on root: SCNNode) {
        if root.childNode(withName: "htAVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVVDew(on root: SCNNode) {
        if root.childNode(withName: "htAVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVVStone(on root: SCNNode) {
        if root.childNode(withName: "htAVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVVBase(on root: SCNNode) {
        if root.childNode(withName: "htAVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
