import SceneKit
import UIKit

/// Soft HT SoftContactTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftContactTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIPBlooms(on: root)
        addEIPStems(on: root)
        addEIPLeaves(on: root)
        addEIPBees(on: root)
        addEIPDew(on: root)
        addEIPGrass(on: root)
        addEIPButterfly(on: root)
        addEIPStone(on: root)
        addEIPSoil(on: root)
        addEIPCloth(on: root)
        addEIPBase(on: root)
        addEIPShadow(on: root)
        polishSoftContactTipMossCrestMaterials(on: root)
    }

    private static func addEIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softContactTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIPStems(on root: SCNNode) {
        if root.childNode(withName: "htEIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softContactTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softContactTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIPBees(on root: SCNNode) {
        if root.childNode(withName: "htEIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softContactTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIPDew(on root: SCNNode) {
        if root.childNode(withName: "htEIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softContactTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softContactTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softContactTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIPStone(on root: SCNNode) {
        if root.childNode(withName: "htEIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softContactTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softContactTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softContactTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIPBase(on root: SCNNode) {
        if root.childNode(withName: "htEIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softContactTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softContactTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftContactTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
