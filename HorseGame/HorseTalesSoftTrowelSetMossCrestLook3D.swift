import SceneKit
import UIKit

/// Soft HT SoftTrowelSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrowelSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGHBlooms(on: root)
        addDGHStems(on: root)
        addDGHLeaves(on: root)
        addDGHBees(on: root)
        addDGHDew(on: root)
        addDGHGrass(on: root)
        addDGHButterfly(on: root)
        addDGHStone(on: root)
        addDGHSoil(on: root)
        addDGHCloth(on: root)
        addDGHBase(on: root)
        addDGHShadow(on: root)
        polishSoftTrowelSetMossCrestMaterials(on: root)
    }

    private static func addDGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrowelSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGHStems(on root: SCNNode) {
        if root.childNode(withName: "htDGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrowelSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrowelSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGHBees(on root: SCNNode) {
        if root.childNode(withName: "htDGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrowelSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGHDew(on root: SCNNode) {
        if root.childNode(withName: "htDGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrowelSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrowelSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrowelSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGHStone(on root: SCNNode) {
        if root.childNode(withName: "htDGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrowelSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrowelSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrowelSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGHBase(on root: SCNNode) {
        if root.childNode(withName: "htDGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrowelSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrowelSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrowelSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
