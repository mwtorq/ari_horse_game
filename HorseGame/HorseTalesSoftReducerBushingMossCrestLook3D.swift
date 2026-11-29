import SceneKit
import UIKit

/// Soft HT SoftReducerBushingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReducerBushingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSLBlooms(on: root)
        addCSLStems(on: root)
        addCSLLeaves(on: root)
        addCSLBees(on: root)
        addCSLDew(on: root)
        addCSLGrass(on: root)
        addCSLButterfly(on: root)
        addCSLStone(on: root)
        addCSLSoil(on: root)
        addCSLCloth(on: root)
        addCSLBase(on: root)
        addCSLShadow(on: root)
        polishSoftReducerBushingMossCrestMaterials(on: root)
    }

    private static func addCSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReducerBushingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSLStems(on root: SCNNode) {
        if root.childNode(withName: "htCSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReducerBushingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReducerBushingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSLBees(on root: SCNNode) {
        if root.childNode(withName: "htCSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReducerBushingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSLDew(on root: SCNNode) {
        if root.childNode(withName: "htCSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReducerBushingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReducerBushingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReducerBushingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSLStone(on root: SCNNode) {
        if root.childNode(withName: "htCSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReducerBushingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReducerBushingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReducerBushingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSLBase(on root: SCNNode) {
        if root.childNode(withName: "htCSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReducerBushingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReducerBushingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReducerBushingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
