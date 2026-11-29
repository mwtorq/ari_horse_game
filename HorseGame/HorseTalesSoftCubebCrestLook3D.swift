import SceneKit
import UIKit

/// Soft HT SoftCubebCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCubebCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCubBlooms(on: root)
        addCubStems(on: root)
        addCubLeaves(on: root)
        addCubBees(on: root)
        addCubDew(on: root)
        addCubGrass(on: root)
        addCubButterfly(on: root)
        addCubStone(on: root)
        addCubSoil(on: root)
        addCubCloth(on: root)
        addCubBase(on: root)
        addCubShadow(on: root)
        polishSoftCubebCrestMaterials(on: root)
    }

    private static func addCubBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCubBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCubebCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCubStems(on root: SCNNode) {
        if root.childNode(withName: "htCubStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCubebCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCubLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCubLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCubebCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCubBees(on root: SCNNode) {
        if root.childNode(withName: "htCubBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCubebCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCubDew(on root: SCNNode) {
        if root.childNode(withName: "htCubDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCubebCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCubGrass(on root: SCNNode) {
        if root.childNode(withName: "htCubGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCubebCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCubButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCubButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCubebCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCubStone(on root: SCNNode) {
        if root.childNode(withName: "htCubStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCubebCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCubSoil(on root: SCNNode) {
        if root.childNode(withName: "htCubSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCubebCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCubCloth(on root: SCNNode) {
        if root.childNode(withName: "htCubCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCubebCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCubBase(on root: SCNNode) {
        if root.childNode(withName: "htCubBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCubebCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCubShadow(on root: SCNNode) {
        if root.childNode(withName: "htCubShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCubShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCubebCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCubebCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
