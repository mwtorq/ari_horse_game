import SceneKit
import UIKit

/// Soft HT SoftCNCPlasmaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCNCPlasmaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWQBlooms(on: root)
        addEWQStems(on: root)
        addEWQLeaves(on: root)
        addEWQBees(on: root)
        addEWQDew(on: root)
        addEWQGrass(on: root)
        addEWQButterfly(on: root)
        addEWQStone(on: root)
        addEWQSoil(on: root)
        addEWQCloth(on: root)
        addEWQBase(on: root)
        addEWQShadow(on: root)
        polishSoftCNCPlasmaMossCrestMaterials(on: root)
    }

    private static func addEWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCNCPlasmaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWQStems(on root: SCNNode) {
        if root.childNode(withName: "htEWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCNCPlasmaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCNCPlasmaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWQBees(on root: SCNNode) {
        if root.childNode(withName: "htEWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCNCPlasmaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWQDew(on root: SCNNode) {
        if root.childNode(withName: "htEWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCNCPlasmaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCNCPlasmaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCNCPlasmaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWQStone(on root: SCNNode) {
        if root.childNode(withName: "htEWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCNCPlasmaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCNCPlasmaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCNCPlasmaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWQBase(on root: SCNNode) {
        if root.childNode(withName: "htEWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCNCPlasmaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCNCPlasmaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCNCPlasmaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
