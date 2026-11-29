import SceneKit
import UIKit

/// Soft HT SoftHardRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBggBlooms(on: root)
        addBggStems(on: root)
        addBggLeaves(on: root)
        addBggBees(on: root)
        addBggDew(on: root)
        addBggGrass(on: root)
        addBggButterfly(on: root)
        addBggStone(on: root)
        addBggSoil(on: root)
        addBggCloth(on: root)
        addBggBase(on: root)
        addBggShadow(on: root)
        polishSoftHardRushCrestMaterials(on: root)
    }

    private static func addBggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBggStems(on root: SCNNode) {
        if root.childNode(withName: "htBggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBggBees(on root: SCNNode) {
        if root.childNode(withName: "htBggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBggDew(on root: SCNNode) {
        if root.childNode(withName: "htBggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBggGrass(on root: SCNNode) {
        if root.childNode(withName: "htBggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBggStone(on root: SCNNode) {
        if root.childNode(withName: "htBggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBggSoil(on root: SCNNode) {
        if root.childNode(withName: "htBggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBggCloth(on root: SCNNode) {
        if root.childNode(withName: "htBggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBggBase(on root: SCNNode) {
        if root.childNode(withName: "htBggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBggShadow(on root: SCNNode) {
        if root.childNode(withName: "htBggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBggShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
