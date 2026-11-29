import SceneKit
import UIKit

/// Soft HT SoftCornucopiaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornucopiaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGneBlooms(on: root)
        addGneStems(on: root)
        addGneLeaves(on: root)
        addGneBees(on: root)
        addGneDew(on: root)
        addGneGrass(on: root)
        addGneButterfly(on: root)
        addGneStone(on: root)
        addGneSoil(on: root)
        addGneCloth(on: root)
        addGneBase(on: root)
        addGneShadow(on: root)
        polishSoftCornucopiaMossCrestMaterials(on: root)
    }

    private static func addGneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornucopiaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGneStems(on root: SCNNode) {
        if root.childNode(withName: "htGneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornucopiaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornucopiaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGneBees(on root: SCNNode) {
        if root.childNode(withName: "htGneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornucopiaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGneDew(on root: SCNNode) {
        if root.childNode(withName: "htGneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornucopiaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGneGrass(on root: SCNNode) {
        if root.childNode(withName: "htGneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornucopiaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornucopiaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGneStone(on root: SCNNode) {
        if root.childNode(withName: "htGneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornucopiaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGneSoil(on root: SCNNode) {
        if root.childNode(withName: "htGneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCornucopiaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGneCloth(on root: SCNNode) {
        if root.childNode(withName: "htGneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCornucopiaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGneBase(on root: SCNNode) {
        if root.childNode(withName: "htGneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCornucopiaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGneShadow(on root: SCNNode) {
        if root.childNode(withName: "htGneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGneShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCornucopiaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornucopiaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
