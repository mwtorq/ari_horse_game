import SceneKit
import UIKit

/// Soft HT SoftCaulkTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaulkTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGXBlooms(on: root)
        addDGXStems(on: root)
        addDGXLeaves(on: root)
        addDGXBees(on: root)
        addDGXDew(on: root)
        addDGXGrass(on: root)
        addDGXButterfly(on: root)
        addDGXStone(on: root)
        addDGXSoil(on: root)
        addDGXCloth(on: root)
        addDGXBase(on: root)
        addDGXShadow(on: root)
        polishSoftCaulkTubeMossCrestMaterials(on: root)
    }

    private static func addDGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaulkTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGXStems(on root: SCNNode) {
        if root.childNode(withName: "htDGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaulkTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaulkTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGXBees(on root: SCNNode) {
        if root.childNode(withName: "htDGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaulkTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGXDew(on root: SCNNode) {
        if root.childNode(withName: "htDGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaulkTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaulkTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaulkTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGXStone(on root: SCNNode) {
        if root.childNode(withName: "htDGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaulkTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCaulkTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCaulkTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGXBase(on root: SCNNode) {
        if root.childNode(withName: "htDGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCaulkTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCaulkTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaulkTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
