import SceneKit
import UIKit

/// Soft HT SoftJobstearsRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJobstearsRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEWBlooms(on: root)
        addAEWStems(on: root)
        addAEWLeaves(on: root)
        addAEWBees(on: root)
        addAEWDew(on: root)
        addAEWGrass(on: root)
        addAEWButterfly(on: root)
        addAEWStone(on: root)
        addAEWSoil(on: root)
        addAEWCloth(on: root)
        addAEWBase(on: root)
        addAEWShadow(on: root)
        polishSoftJobstearsRowMossCrestMaterials(on: root)
    }

    private static func addAEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJobstearsRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEWStems(on root: SCNNode) {
        if root.childNode(withName: "htAEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJobstearsRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJobstearsRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEWBees(on root: SCNNode) {
        if root.childNode(withName: "htAEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJobstearsRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEWDew(on root: SCNNode) {
        if root.childNode(withName: "htAEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJobstearsRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJobstearsRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJobstearsRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEWStone(on root: SCNNode) {
        if root.childNode(withName: "htAEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJobstearsRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEWBase(on root: SCNNode) {
        if root.childNode(withName: "htAEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJobstearsRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
