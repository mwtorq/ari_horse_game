import SceneKit
import UIKit

/// Soft HT AnemoneWind accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAnemoneWindLook3D {

    static func applyAll(on root: SCNNode) {
        addAnwBlooms(on: root)
        addAnwStems(on: root)
        addAnwLeaves(on: root)
        addAnwBees(on: root)
        addAnwDew(on: root)
        addAnwGrass(on: root)
        addAnwButterfly(on: root)
        addAnwStone(on: root)
        addAnwSoil(on: root)
        addAnwCloth(on: root)
        addAnwBase(on: root)
        addAnwShadow(on: root)
        polishAnemoneWindMaterials(on: root)
    }

    private static func addAnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.anemoneWindBloom(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.12, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnwStems(on root: SCNNode) {
        if root.childNode(withName: "htAnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.anemoneWindStem(index: i)
            st.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.06, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.anemoneWindLeaf(index: i)
            l.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.15, p.z + 0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnwBees(on root: SCNNode) {
        if root.childNode(withName: "htAnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.anemoneWindBee(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.12, 0.22, p.z + 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnwDew(on root: SCNNode) {
        if root.childNode(withName: "htAnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.anemoneWindDew(index: i)
            d.position = SCNVector3(p.x + -0.2 + Float(i) * 0.08, 0.07, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.anemoneWindGrass(index: i)
            g.position = SCNVector3(p.x + -0.35 + Float(i) * 0.1, 0.14, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.anemoneWindButterfly(index: i)
            b.position = SCNVector3(p.x + -0.1 + Float(i) * 0.2, 0.28, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnwStone(on root: SCNNode) {
        if root.childNode(withName: "htAnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.anemoneWindStone(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.anemoneWindSoil()
        so.position = SCNVector3(p.x + -0.1, 0.03, p.z + 0.75)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addAnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.anemoneWindCloth()
        c.position = SCNVector3(p.x + -0.1, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAnwBase(on root: SCNNode) {
        if root.childNode(withName: "htAnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.anemoneWindBase()
        b.position = SCNVector3(p.x + -0.1, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnwShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.anemoneWindShadow()
        sh.position = SCNVector3(p.x + -0.1, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAnemoneWindMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
