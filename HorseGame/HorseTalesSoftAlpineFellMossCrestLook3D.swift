import SceneKit
import UIKit

/// Soft HT SoftAlpineFellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineFellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQkwBlooms(on: root)
        addQkwStems(on: root)
        addQkwLeaves(on: root)
        addQkwBees(on: root)
        addQkwDew(on: root)
        addQkwGrass(on: root)
        addQkwButterfly(on: root)
        addQkwStone(on: root)
        addQkwSoil(on: root)
        addQkwCloth(on: root)
        addQkwBase(on: root)
        addQkwShadow(on: root)
        polishSoftAlpineFellMossCrestMaterials(on: root)
    }

    private static func addQkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineFellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkwStems(on root: SCNNode) {
        if root.childNode(withName: "htQkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineFellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineFellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQkwBees(on root: SCNNode) {
        if root.childNode(withName: "htQkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineFellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkwDew(on root: SCNNode) {
        if root.childNode(withName: "htQkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineFellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineFellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineFellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkwStone(on root: SCNNode) {
        if root.childNode(withName: "htQkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineFellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineFellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineFellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkwBase(on root: SCNNode) {
        if root.childNode(withName: "htQkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineFellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlpineFellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineFellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
