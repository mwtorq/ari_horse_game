import SceneKit
import UIKit

/// Soft HT SoftPuffballCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPuffballCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPufBlooms(on: root)
        addPufStems(on: root)
        addPufLeaves(on: root)
        addPufBees(on: root)
        addPufDew(on: root)
        addPufGrass(on: root)
        addPufButterfly(on: root)
        addPufStone(on: root)
        addPufSoil(on: root)
        addPufCloth(on: root)
        addPufBase(on: root)
        addPufShadow(on: root)
        polishSoftPuffballCrestMaterials(on: root)
    }

    private static func addPufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPuffballCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPufStems(on root: SCNNode) {
        if root.childNode(withName: "htPufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPuffballCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPuffballCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPufBees(on root: SCNNode) {
        if root.childNode(withName: "htPufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPuffballCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPufDew(on root: SCNNode) {
        if root.childNode(withName: "htPufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPuffballCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPufGrass(on root: SCNNode) {
        if root.childNode(withName: "htPufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPuffballCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPuffballCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPufStone(on root: SCNNode) {
        if root.childNode(withName: "htPufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPuffballCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPufSoil(on root: SCNNode) {
        if root.childNode(withName: "htPufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPuffballCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPufCloth(on root: SCNNode) {
        if root.childNode(withName: "htPufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPuffballCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPufBase(on root: SCNNode) {
        if root.childNode(withName: "htPufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPuffballCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPufShadow(on root: SCNNode) {
        if root.childNode(withName: "htPufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPufShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPuffballCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPuffballCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
