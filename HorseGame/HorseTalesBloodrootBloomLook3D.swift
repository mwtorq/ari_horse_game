import SceneKit
import UIKit

/// Soft HT BloodrootBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBloodrootBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBlbBlooms(on: root)
        addBlbStems(on: root)
        addBlbLeaves(on: root)
        addBlbBees(on: root)
        addBlbDew(on: root)
        addBlbGrass(on: root)
        addBlbButterfly(on: root)
        addBlbStone(on: root)
        addBlbSoil(on: root)
        addBlbCloth(on: root)
        addBlbBase(on: root)
        addBlbShadow(on: root)
        polishBloodrootBloomMaterials(on: root)
    }

    private static func addBlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.bloodrootBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.1, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlbStems(on root: SCNNode) {
        if root.childNode(withName: "htBlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.bloodrootBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.05, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.bloodrootBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6000000000000001 + Float(i) * 0.12, 0.13, p.z + -0.39999999999999997)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlbBees(on root: SCNNode) {
        if root.childNode(withName: "htBlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.bloodrootBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.45000000000000007 + Float(i) * 0.12, 0.18, p.z + -0.24999999999999997)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlbDew(on root: SCNNode) {
        if root.childNode(withName: "htBlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.bloodrootBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.06, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.bloodrootBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.12000000000000001, p.z + -0.44999999999999996)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.bloodrootBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.24, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlbStone(on root: SCNNode) {
        if root.childNode(withName: "htBlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.bloodrootBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.18, 0.05, p.z + -0.19999999999999998)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.bloodrootBloomSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.bloodrootBloomCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBlbBase(on root: SCNNode) {
        if root.childNode(withName: "htBlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.bloodrootBloomBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlbShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.bloodrootBloomShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBloodrootBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
