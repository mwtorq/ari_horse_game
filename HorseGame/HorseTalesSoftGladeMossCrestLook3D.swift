import SceneKit
import UIKit

/// Soft HT SoftGladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGlbBlooms(on: root)
        addGlbStems(on: root)
        addGlbLeaves(on: root)
        addGlbBees(on: root)
        addGlbDew(on: root)
        addGlbGrass(on: root)
        addGlbButterfly(on: root)
        addGlbStone(on: root)
        addGlbSoil(on: root)
        addGlbCloth(on: root)
        addGlbBase(on: root)
        addGlbShadow(on: root)
        polishSoftGladeMossCrestMaterials(on: root)
    }

    private static func addGlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlbStems(on root: SCNNode) {
        if root.childNode(withName: "htGlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlbBees(on root: SCNNode) {
        if root.childNode(withName: "htGlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlbDew(on root: SCNNode) {
        if root.childNode(withName: "htGlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlbStone(on root: SCNNode) {
        if root.childNode(withName: "htGlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htGlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlbBase(on root: SCNNode) {
        if root.childNode(withName: "htGlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlbShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
