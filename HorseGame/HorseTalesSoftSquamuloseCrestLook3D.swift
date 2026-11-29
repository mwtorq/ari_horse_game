import SceneKit
import UIKit

/// Soft HT SoftSquamuloseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquamuloseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqvBlooms(on: root)
        addSqvStems(on: root)
        addSqvLeaves(on: root)
        addSqvBees(on: root)
        addSqvDew(on: root)
        addSqvGrass(on: root)
        addSqvButterfly(on: root)
        addSqvStone(on: root)
        addSqvSoil(on: root)
        addSqvCloth(on: root)
        addSqvBase(on: root)
        addSqvShadow(on: root)
        polishSoftSquamuloseCrestMaterials(on: root)
    }

    private static func addSqvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquamuloseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqvStems(on root: SCNNode) {
        if root.childNode(withName: "htSqvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquamuloseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquamuloseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqvBees(on root: SCNNode) {
        if root.childNode(withName: "htSqvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquamuloseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqvDew(on root: SCNNode) {
        if root.childNode(withName: "htSqvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquamuloseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquamuloseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquamuloseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqvStone(on root: SCNNode) {
        if root.childNode(withName: "htSqvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquamuloseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquamuloseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquamuloseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqvBase(on root: SCNNode) {
        if root.childNode(withName: "htSqvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquamuloseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqvShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSquamuloseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquamuloseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
