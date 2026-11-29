import SceneKit
import UIKit

/// Soft HT SoftJudgesBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJudgesBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZMBlooms(on: root)
        addAZMStems(on: root)
        addAZMLeaves(on: root)
        addAZMBees(on: root)
        addAZMDew(on: root)
        addAZMGrass(on: root)
        addAZMButterfly(on: root)
        addAZMStone(on: root)
        addAZMSoil(on: root)
        addAZMCloth(on: root)
        addAZMBase(on: root)
        addAZMShadow(on: root)
        polishSoftJudgesBoxMossCrestMaterials(on: root)
    }

    private static func addAZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJudgesBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZMStems(on root: SCNNode) {
        if root.childNode(withName: "htAZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJudgesBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJudgesBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZMBees(on root: SCNNode) {
        if root.childNode(withName: "htAZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJudgesBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZMDew(on root: SCNNode) {
        if root.childNode(withName: "htAZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJudgesBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJudgesBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJudgesBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZMStone(on root: SCNNode) {
        if root.childNode(withName: "htAZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJudgesBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJudgesBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJudgesBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZMBase(on root: SCNNode) {
        if root.childNode(withName: "htAZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJudgesBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJudgesBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJudgesBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
