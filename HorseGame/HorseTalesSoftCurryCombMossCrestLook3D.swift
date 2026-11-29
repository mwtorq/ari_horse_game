import SceneKit
import UIKit

/// Soft HT SoftCurryCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurryCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMycBlooms(on: root)
        addMycStems(on: root)
        addMycLeaves(on: root)
        addMycBees(on: root)
        addMycDew(on: root)
        addMycGrass(on: root)
        addMycButterfly(on: root)
        addMycStone(on: root)
        addMycSoil(on: root)
        addMycCloth(on: root)
        addMycBase(on: root)
        addMycShadow(on: root)
        polishSoftCurryCombMossCrestMaterials(on: root)
    }

    private static func addMycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurryCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMycStems(on root: SCNNode) {
        if root.childNode(withName: "htMycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurryCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurryCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMycBees(on root: SCNNode) {
        if root.childNode(withName: "htMycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurryCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMycDew(on root: SCNNode) {
        if root.childNode(withName: "htMycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurryCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMycGrass(on root: SCNNode) {
        if root.childNode(withName: "htMycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurryCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurryCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMycStone(on root: SCNNode) {
        if root.childNode(withName: "htMycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurryCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMycSoil(on root: SCNNode) {
        if root.childNode(withName: "htMycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCurryCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMycCloth(on root: SCNNode) {
        if root.childNode(withName: "htMycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCurryCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMycBase(on root: SCNNode) {
        if root.childNode(withName: "htMycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCurryCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMycShadow(on root: SCNNode) {
        if root.childNode(withName: "htMycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMycShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCurryCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurryCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
