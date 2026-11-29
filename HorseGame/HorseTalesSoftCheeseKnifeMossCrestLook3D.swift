import SceneKit
import UIKit

/// Soft HT SoftCheeseKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheeseKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXQBlooms(on: root)
        addDXQStems(on: root)
        addDXQLeaves(on: root)
        addDXQBees(on: root)
        addDXQDew(on: root)
        addDXQGrass(on: root)
        addDXQButterfly(on: root)
        addDXQStone(on: root)
        addDXQSoil(on: root)
        addDXQCloth(on: root)
        addDXQBase(on: root)
        addDXQShadow(on: root)
        polishSoftCheeseKnifeMossCrestMaterials(on: root)
    }

    private static func addDXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheeseKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXQStems(on root: SCNNode) {
        if root.childNode(withName: "htDXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheeseKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheeseKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXQBees(on root: SCNNode) {
        if root.childNode(withName: "htDXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheeseKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXQDew(on root: SCNNode) {
        if root.childNode(withName: "htDXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheeseKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheeseKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheeseKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXQStone(on root: SCNNode) {
        if root.childNode(withName: "htDXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheeseKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCheeseKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCheeseKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXQBase(on root: SCNNode) {
        if root.childNode(withName: "htDXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCheeseKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCheeseKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheeseKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
