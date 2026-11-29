import SceneKit
import UIKit

/// Soft HT SoftSugarSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABWBlooms(on: root)
        addABWStems(on: root)
        addABWLeaves(on: root)
        addABWBees(on: root)
        addABWDew(on: root)
        addABWGrass(on: root)
        addABWButterfly(on: root)
        addABWStone(on: root)
        addABWSoil(on: root)
        addABWCloth(on: root)
        addABWBase(on: root)
        addABWShadow(on: root)
        polishSoftSugarSnapMossCrestMaterials(on: root)
    }

    private static func addABWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABWStems(on root: SCNNode) {
        if root.childNode(withName: "htABWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABWBees(on root: SCNNode) {
        if root.childNode(withName: "htABWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABWDew(on root: SCNNode) {
        if root.childNode(withName: "htABWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABWGrass(on root: SCNNode) {
        if root.childNode(withName: "htABWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABWStone(on root: SCNNode) {
        if root.childNode(withName: "htABWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABWSoil(on root: SCNNode) {
        if root.childNode(withName: "htABWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSugarSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABWCloth(on root: SCNNode) {
        if root.childNode(withName: "htABWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSugarSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABWBase(on root: SCNNode) {
        if root.childNode(withName: "htABWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSugarSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABWShadow(on root: SCNNode) {
        if root.childNode(withName: "htABWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSugarSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
