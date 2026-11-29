import SceneKit
import UIKit

/// Soft HT SoftWoolMittenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoolMittenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWyjBlooms(on: root)
        addWyjStems(on: root)
        addWyjLeaves(on: root)
        addWyjBees(on: root)
        addWyjDew(on: root)
        addWyjGrass(on: root)
        addWyjButterfly(on: root)
        addWyjStone(on: root)
        addWyjSoil(on: root)
        addWyjCloth(on: root)
        addWyjBase(on: root)
        addWyjShadow(on: root)
        polishSoftWoolMittenMossCrestMaterials(on: root)
    }

    private static func addWyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoolMittenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyjStems(on root: SCNNode) {
        if root.childNode(withName: "htWyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoolMittenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoolMittenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWyjBees(on root: SCNNode) {
        if root.childNode(withName: "htWyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoolMittenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyjDew(on root: SCNNode) {
        if root.childNode(withName: "htWyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoolMittenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htWyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoolMittenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoolMittenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyjStone(on root: SCNNode) {
        if root.childNode(withName: "htWyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoolMittenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htWyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoolMittenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htWyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoolMittenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyjBase(on root: SCNNode) {
        if root.childNode(withName: "htWyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoolMittenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htWyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoolMittenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoolMittenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
