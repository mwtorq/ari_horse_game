import SceneKit
import UIKit

/// Soft HT SoftCosmosMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCosmosMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKcqBlooms(on: root)
        addKcqStems(on: root)
        addKcqLeaves(on: root)
        addKcqBees(on: root)
        addKcqDew(on: root)
        addKcqGrass(on: root)
        addKcqButterfly(on: root)
        addKcqStone(on: root)
        addKcqSoil(on: root)
        addKcqCloth(on: root)
        addKcqBase(on: root)
        addKcqShadow(on: root)
        polishSoftCosmosMossCrestMaterials(on: root)
    }

    private static func addKcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCosmosMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKcqStems(on root: SCNNode) {
        if root.childNode(withName: "htKcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCosmosMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCosmosMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKcqBees(on root: SCNNode) {
        if root.childNode(withName: "htKcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCosmosMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKcqDew(on root: SCNNode) {
        if root.childNode(withName: "htKcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCosmosMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htKcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCosmosMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCosmosMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKcqStone(on root: SCNNode) {
        if root.childNode(withName: "htKcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCosmosMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htKcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosmosMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htKcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosmosMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKcqBase(on root: SCNNode) {
        if root.childNode(withName: "htKcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosmosMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htKcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKcqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosmosMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCosmosMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
