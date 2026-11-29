import SceneKit
import UIKit

/// Soft HT SoftPachyphialeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPachyphialeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPnwBlooms(on: root)
        addPnwStems(on: root)
        addPnwLeaves(on: root)
        addPnwBees(on: root)
        addPnwDew(on: root)
        addPnwGrass(on: root)
        addPnwButterfly(on: root)
        addPnwStone(on: root)
        addPnwSoil(on: root)
        addPnwCloth(on: root)
        addPnwBase(on: root)
        addPnwShadow(on: root)
        polishSoftPachyphialeCrestMaterials(on: root)
    }

    private static func addPnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPachyphialeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnwStems(on root: SCNNode) {
        if root.childNode(withName: "htPnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPachyphialeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPachyphialeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPnwBees(on root: SCNNode) {
        if root.childNode(withName: "htPnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPachyphialeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnwDew(on root: SCNNode) {
        if root.childNode(withName: "htPnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPachyphialeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPachyphialeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPachyphialeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnwStone(on root: SCNNode) {
        if root.childNode(withName: "htPnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPachyphialeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPachyphialeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPachyphialeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnwBase(on root: SCNNode) {
        if root.childNode(withName: "htPnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPachyphialeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPachyphialeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPachyphialeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
