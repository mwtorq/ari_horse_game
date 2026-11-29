import SceneKit
import UIKit

/// Soft HT SoftHydrangea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydrangeaLook3D {

    static func applyAll(on root: SCNNode) {
        addShyBlooms(on: root)
        addShyStems(on: root)
        addShyLeaves(on: root)
        addShyBees(on: root)
        addShyDew(on: root)
        addShyGrass(on: root)
        addShyButterfly(on: root)
        addShyStone(on: root)
        addShySoil(on: root)
        addShyCloth(on: root)
        addShyBase(on: root)
        addShyShadow(on: root)
        polishSoftHydrangeaMaterials(on: root)
    }

    private static func addShyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydrangeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShyStems(on root: SCNNode) {
        if root.childNode(withName: "htShyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydrangeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydrangeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShyBees(on root: SCNNode) {
        if root.childNode(withName: "htShyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydrangeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShyDew(on root: SCNNode) {
        if root.childNode(withName: "htShyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydrangeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShyGrass(on root: SCNNode) {
        if root.childNode(withName: "htShyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydrangeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydrangeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShyStone(on root: SCNNode) {
        if root.childNode(withName: "htShyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydrangeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShySoil(on root: SCNNode) {
        if root.childNode(withName: "htShySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShyCloth(on root: SCNNode) {
        if root.childNode(withName: "htShyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShyBase(on root: SCNNode) {
        if root.childNode(withName: "htShyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShyShadow(on root: SCNNode) {
        if root.childNode(withName: "htShyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydrangeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
