import SceneKit
import UIKit

/// Soft HT SoftPixieCupCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPixieCupCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPixBlooms(on: root)
        addPixStems(on: root)
        addPixLeaves(on: root)
        addPixBees(on: root)
        addPixDew(on: root)
        addPixGrass(on: root)
        addPixButterfly(on: root)
        addPixStone(on: root)
        addPixSoil(on: root)
        addPixCloth(on: root)
        addPixBase(on: root)
        addPixShadow(on: root)
        polishSoftPixieCupCrestMaterials(on: root)
    }

    private static func addPixBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPixBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPixieCupCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPixStems(on root: SCNNode) {
        if root.childNode(withName: "htPixStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPixieCupCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPixLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPixLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPixieCupCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPixBees(on root: SCNNode) {
        if root.childNode(withName: "htPixBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPixieCupCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPixDew(on root: SCNNode) {
        if root.childNode(withName: "htPixDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPixieCupCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPixGrass(on root: SCNNode) {
        if root.childNode(withName: "htPixGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPixieCupCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPixButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPixButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPixieCupCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPixStone(on root: SCNNode) {
        if root.childNode(withName: "htPixStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPixieCupCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPixSoil(on root: SCNNode) {
        if root.childNode(withName: "htPixSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPixieCupCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPixCloth(on root: SCNNode) {
        if root.childNode(withName: "htPixCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPixieCupCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPixBase(on root: SCNNode) {
        if root.childNode(withName: "htPixBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPixieCupCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPixShadow(on root: SCNNode) {
        if root.childNode(withName: "htPixShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPixShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPixieCupCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPixieCupCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
