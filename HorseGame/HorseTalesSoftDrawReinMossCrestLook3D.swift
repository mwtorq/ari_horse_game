import SceneKit
import UIKit

/// Soft HT SoftDrawReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVWBlooms(on: root)
        addAVWStems(on: root)
        addAVWLeaves(on: root)
        addAVWBees(on: root)
        addAVWDew(on: root)
        addAVWGrass(on: root)
        addAVWButterfly(on: root)
        addAVWStone(on: root)
        addAVWSoil(on: root)
        addAVWCloth(on: root)
        addAVWBase(on: root)
        addAVWShadow(on: root)
        polishSoftDrawReinMossCrestMaterials(on: root)
    }

    private static func addAVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVWStems(on root: SCNNode) {
        if root.childNode(withName: "htAVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVWBees(on root: SCNNode) {
        if root.childNode(withName: "htAVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVWDew(on root: SCNNode) {
        if root.childNode(withName: "htAVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVWStone(on root: SCNNode) {
        if root.childNode(withName: "htAVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVWBase(on root: SCNNode) {
        if root.childNode(withName: "htAVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
