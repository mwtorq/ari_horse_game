import SceneKit
import UIKit

/// Soft HT SoftOarLockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOarLockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZmwBlooms(on: root)
        addZmwStems(on: root)
        addZmwLeaves(on: root)
        addZmwBees(on: root)
        addZmwDew(on: root)
        addZmwGrass(on: root)
        addZmwButterfly(on: root)
        addZmwStone(on: root)
        addZmwSoil(on: root)
        addZmwCloth(on: root)
        addZmwBase(on: root)
        addZmwShadow(on: root)
        polishSoftOarLockMossCrestMaterials(on: root)
    }

    private static func addZmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOarLockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmwStems(on root: SCNNode) {
        if root.childNode(withName: "htZmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOarLockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOarLockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZmwBees(on root: SCNNode) {
        if root.childNode(withName: "htZmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOarLockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmwDew(on root: SCNNode) {
        if root.childNode(withName: "htZmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOarLockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOarLockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOarLockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmwStone(on root: SCNNode) {
        if root.childNode(withName: "htZmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOarLockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOarLockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOarLockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmwBase(on root: SCNNode) {
        if root.childNode(withName: "htZmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOarLockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOarLockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOarLockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
