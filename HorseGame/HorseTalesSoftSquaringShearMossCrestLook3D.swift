import SceneKit
import UIKit

/// Soft HT SoftSquaringShearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquaringShearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVWBlooms(on: root)
        addEVWStems(on: root)
        addEVWLeaves(on: root)
        addEVWBees(on: root)
        addEVWDew(on: root)
        addEVWGrass(on: root)
        addEVWButterfly(on: root)
        addEVWStone(on: root)
        addEVWSoil(on: root)
        addEVWCloth(on: root)
        addEVWBase(on: root)
        addEVWShadow(on: root)
        polishSoftSquaringShearMossCrestMaterials(on: root)
    }

    private static func addEVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquaringShearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVWStems(on root: SCNNode) {
        if root.childNode(withName: "htEVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquaringShearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquaringShearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVWBees(on root: SCNNode) {
        if root.childNode(withName: "htEVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquaringShearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVWDew(on root: SCNNode) {
        if root.childNode(withName: "htEVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquaringShearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquaringShearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquaringShearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVWStone(on root: SCNNode) {
        if root.childNode(withName: "htEVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquaringShearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquaringShearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquaringShearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVWBase(on root: SCNNode) {
        if root.childNode(withName: "htEVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquaringShearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquaringShearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquaringShearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
