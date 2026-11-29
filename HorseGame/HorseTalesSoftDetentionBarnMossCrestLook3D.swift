import SceneKit
import UIKit

/// Soft HT SoftDetentionBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDetentionBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJXBlooms(on: root)
        addGJXStems(on: root)
        addGJXLeaves(on: root)
        addGJXBees(on: root)
        addGJXDew(on: root)
        addGJXGrass(on: root)
        addGJXButterfly(on: root)
        addGJXStone(on: root)
        addGJXSoil(on: root)
        addGJXCloth(on: root)
        addGJXBase(on: root)
        addGJXShadow(on: root)
        polishSoftDetentionBarnMossCrestMaterials(on: root)
    }

    private static func addGJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDetentionBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJXStems(on root: SCNNode) {
        if root.childNode(withName: "htGJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDetentionBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDetentionBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJXBees(on root: SCNNode) {
        if root.childNode(withName: "htGJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDetentionBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJXDew(on root: SCNNode) {
        if root.childNode(withName: "htGJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDetentionBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDetentionBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDetentionBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJXStone(on root: SCNNode) {
        if root.childNode(withName: "htGJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDetentionBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetentionBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetentionBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJXBase(on root: SCNNode) {
        if root.childNode(withName: "htGJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetentionBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetentionBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDetentionBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
