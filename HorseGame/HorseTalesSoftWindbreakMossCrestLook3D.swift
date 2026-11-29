import SceneKit
import UIKit

/// Soft HT SoftWindbreakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindbreakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGweBlooms(on: root)
        addGweStems(on: root)
        addGweLeaves(on: root)
        addGweBees(on: root)
        addGweDew(on: root)
        addGweGrass(on: root)
        addGweButterfly(on: root)
        addGweStone(on: root)
        addGweSoil(on: root)
        addGweCloth(on: root)
        addGweBase(on: root)
        addGweShadow(on: root)
        polishSoftWindbreakMossCrestMaterials(on: root)
    }

    private static func addGweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindbreakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGweStems(on root: SCNNode) {
        if root.childNode(withName: "htGweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindbreakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindbreakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGweBees(on root: SCNNode) {
        if root.childNode(withName: "htGweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindbreakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGweDew(on root: SCNNode) {
        if root.childNode(withName: "htGweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindbreakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGweGrass(on root: SCNNode) {
        if root.childNode(withName: "htGweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindbreakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindbreakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGweStone(on root: SCNNode) {
        if root.childNode(withName: "htGweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindbreakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGweSoil(on root: SCNNode) {
        if root.childNode(withName: "htGweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWindbreakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGweCloth(on root: SCNNode) {
        if root.childNode(withName: "htGweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWindbreakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGweBase(on root: SCNNode) {
        if root.childNode(withName: "htGweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWindbreakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGweShadow(on root: SCNNode) {
        if root.childNode(withName: "htGweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGweShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWindbreakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindbreakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
