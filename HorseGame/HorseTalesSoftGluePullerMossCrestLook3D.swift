import SceneKit
import UIKit

/// Soft HT SoftGluePullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGluePullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETKBlooms(on: root)
        addETKStems(on: root)
        addETKLeaves(on: root)
        addETKBees(on: root)
        addETKDew(on: root)
        addETKGrass(on: root)
        addETKButterfly(on: root)
        addETKStone(on: root)
        addETKSoil(on: root)
        addETKCloth(on: root)
        addETKBase(on: root)
        addETKShadow(on: root)
        polishSoftGluePullerMossCrestMaterials(on: root)
    }

    private static func addETKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGluePullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETKStems(on root: SCNNode) {
        if root.childNode(withName: "htETKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGluePullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGluePullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETKBees(on root: SCNNode) {
        if root.childNode(withName: "htETKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGluePullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETKDew(on root: SCNNode) {
        if root.childNode(withName: "htETKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGluePullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETKGrass(on root: SCNNode) {
        if root.childNode(withName: "htETKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGluePullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGluePullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETKStone(on root: SCNNode) {
        if root.childNode(withName: "htETKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGluePullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETKSoil(on root: SCNNode) {
        if root.childNode(withName: "htETKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGluePullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETKCloth(on root: SCNNode) {
        if root.childNode(withName: "htETKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGluePullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETKBase(on root: SCNNode) {
        if root.childNode(withName: "htETKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGluePullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETKShadow(on root: SCNNode) {
        if root.childNode(withName: "htETKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGluePullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGluePullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
