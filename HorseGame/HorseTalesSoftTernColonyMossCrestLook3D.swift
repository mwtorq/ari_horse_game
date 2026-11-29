import SceneKit
import UIKit

/// Soft HT SoftTernColonyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTernColonyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAauBlooms(on: root)
        addAauStems(on: root)
        addAauLeaves(on: root)
        addAauBees(on: root)
        addAauDew(on: root)
        addAauGrass(on: root)
        addAauButterfly(on: root)
        addAauStone(on: root)
        addAauSoil(on: root)
        addAauCloth(on: root)
        addAauBase(on: root)
        addAauShadow(on: root)
        polishSoftTernColonyMossCrestMaterials(on: root)
    }

    private static func addAauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTernColonyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAauStems(on root: SCNNode) {
        if root.childNode(withName: "htAauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTernColonyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTernColonyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAauBees(on root: SCNNode) {
        if root.childNode(withName: "htAauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTernColonyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAauDew(on root: SCNNode) {
        if root.childNode(withName: "htAauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTernColonyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAauGrass(on root: SCNNode) {
        if root.childNode(withName: "htAauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTernColonyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTernColonyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAauStone(on root: SCNNode) {
        if root.childNode(withName: "htAauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTernColonyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAauSoil(on root: SCNNode) {
        if root.childNode(withName: "htAauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTernColonyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAauCloth(on root: SCNNode) {
        if root.childNode(withName: "htAauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTernColonyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAauBase(on root: SCNNode) {
        if root.childNode(withName: "htAauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTernColonyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAauShadow(on root: SCNNode) {
        if root.childNode(withName: "htAauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAauShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTernColonyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTernColonyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
