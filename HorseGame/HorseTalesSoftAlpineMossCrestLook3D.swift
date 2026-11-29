import SceneKit
import UIKit

/// Soft HT SoftAlpineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAlrBlooms(on: root)
        addAlrStems(on: root)
        addAlrLeaves(on: root)
        addAlrBees(on: root)
        addAlrDew(on: root)
        addAlrGrass(on: root)
        addAlrButterfly(on: root)
        addAlrStone(on: root)
        addAlrSoil(on: root)
        addAlrCloth(on: root)
        addAlrBase(on: root)
        addAlrShadow(on: root)
        polishSoftAlpineMossCrestMaterials(on: root)
    }

    private static func addAlrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAlrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlrStems(on root: SCNNode) {
        if root.childNode(withName: "htAlrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAlrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAlrBees(on root: SCNNode) {
        if root.childNode(withName: "htAlrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlrDew(on root: SCNNode) {
        if root.childNode(withName: "htAlrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAlrGrass(on root: SCNNode) {
        if root.childNode(withName: "htAlrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAlrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAlrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlrStone(on root: SCNNode) {
        if root.childNode(withName: "htAlrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlrSoil(on root: SCNNode) {
        if root.childNode(withName: "htAlrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlrCloth(on root: SCNNode) {
        if root.childNode(withName: "htAlrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlrBase(on root: SCNNode) {
        if root.childNode(withName: "htAlrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlrShadow(on root: SCNNode) {
        if root.childNode(withName: "htAlrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlrShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
