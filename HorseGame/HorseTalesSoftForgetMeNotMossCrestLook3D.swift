import SceneKit
import UIKit

/// Soft HT SoftForgetMeNotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgetMeNotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEteBlooms(on: root)
        addEteStems(on: root)
        addEteLeaves(on: root)
        addEteBees(on: root)
        addEteDew(on: root)
        addEteGrass(on: root)
        addEteButterfly(on: root)
        addEteStone(on: root)
        addEteSoil(on: root)
        addEteCloth(on: root)
        addEteBase(on: root)
        addEteShadow(on: root)
        polishSoftForgetMeNotMossCrestMaterials(on: root)
    }

    private static func addEteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgetMeNotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEteStems(on root: SCNNode) {
        if root.childNode(withName: "htEteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgetMeNotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgetMeNotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEteBees(on root: SCNNode) {
        if root.childNode(withName: "htEteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgetMeNotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEteDew(on root: SCNNode) {
        if root.childNode(withName: "htEteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgetMeNotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEteGrass(on root: SCNNode) {
        if root.childNode(withName: "htEteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgetMeNotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgetMeNotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEteStone(on root: SCNNode) {
        if root.childNode(withName: "htEteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgetMeNotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEteSoil(on root: SCNNode) {
        if root.childNode(withName: "htEteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForgetMeNotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEteCloth(on root: SCNNode) {
        if root.childNode(withName: "htEteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForgetMeNotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEteBase(on root: SCNNode) {
        if root.childNode(withName: "htEteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForgetMeNotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEteShadow(on root: SCNNode) {
        if root.childNode(withName: "htEteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEteShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForgetMeNotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgetMeNotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
