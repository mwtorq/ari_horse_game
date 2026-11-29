import SceneKit
import UIKit

/// Soft HT SoftWalnutHullMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWalnutHullMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEckBlooms(on: root)
        addEckStems(on: root)
        addEckLeaves(on: root)
        addEckBees(on: root)
        addEckDew(on: root)
        addEckGrass(on: root)
        addEckButterfly(on: root)
        addEckStone(on: root)
        addEckSoil(on: root)
        addEckCloth(on: root)
        addEckBase(on: root)
        addEckShadow(on: root)
        polishSoftWalnutHullMossCrestMaterials(on: root)
    }

    private static func addEckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWalnutHullMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEckStems(on root: SCNNode) {
        if root.childNode(withName: "htEckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWalnutHullMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWalnutHullMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEckBees(on root: SCNNode) {
        if root.childNode(withName: "htEckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWalnutHullMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEckDew(on root: SCNNode) {
        if root.childNode(withName: "htEckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWalnutHullMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEckGrass(on root: SCNNode) {
        if root.childNode(withName: "htEckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWalnutHullMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWalnutHullMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEckStone(on root: SCNNode) {
        if root.childNode(withName: "htEckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWalnutHullMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEckSoil(on root: SCNNode) {
        if root.childNode(withName: "htEckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWalnutHullMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEckCloth(on root: SCNNode) {
        if root.childNode(withName: "htEckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWalnutHullMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEckBase(on root: SCNNode) {
        if root.childNode(withName: "htEckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWalnutHullMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEckShadow(on root: SCNNode) {
        if root.childNode(withName: "htEckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEckShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWalnutHullMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWalnutHullMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
