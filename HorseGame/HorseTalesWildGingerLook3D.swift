import SceneKit
import UIKit

/// Soft HT WildGinger accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWildGingerLook3D {

    static func applyAll(on root: SCNNode) {
        addWgiBlooms(on: root)
        addWgiStems(on: root)
        addWgiLeaves(on: root)
        addWgiBees(on: root)
        addWgiDew(on: root)
        addWgiGrass(on: root)
        addWgiButterfly(on: root)
        addWgiStone(on: root)
        addWgiSoil(on: root)
        addWgiCloth(on: root)
        addWgiBase(on: root)
        addWgiShadow(on: root)
        polishWildGingerMaterials(on: root)
    }

    private static func addWgiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWgiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.wildGingerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.08, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgiStems(on root: SCNNode) {
        if root.childNode(withName: "htWgiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.wildGingerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.04, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWgiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.wildGingerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.11, p.z + 0.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWgiBees(on root: SCNNode) {
        if root.childNode(withName: "htWgiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.wildGingerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.14, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgiDew(on root: SCNNode) {
        if root.childNode(withName: "htWgiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.wildGingerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.05, p.z + 0.7)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWgiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWgiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.wildGingerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.1, p.z + 0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWgiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWgiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.wildGingerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.2, p.z + 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgiStone(on root: SCNNode) {
        if root.childNode(withName: "htWgiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.wildGingerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.8)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWgiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.wildGingerSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.7)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWgiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWgiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.wildGingerCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.7)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWgiBase(on root: SCNNode) {
        if root.childNode(withName: "htWgiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.wildGingerBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWgiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWgiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgiShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.wildGingerShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.7)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWildGingerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
