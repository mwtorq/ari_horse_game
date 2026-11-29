import SceneKit
import UIKit

/// Soft HT SoftScrambledEggSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrambledEggSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRpxBlooms(on: root)
        addRpxStems(on: root)
        addRpxLeaves(on: root)
        addRpxBees(on: root)
        addRpxDew(on: root)
        addRpxGrass(on: root)
        addRpxButterfly(on: root)
        addRpxStone(on: root)
        addRpxSoil(on: root)
        addRpxCloth(on: root)
        addRpxBase(on: root)
        addRpxShadow(on: root)
        polishSoftScrambledEggSlimeCrestMaterials(on: root)
    }

    private static func addRpxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRpxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrambledEggSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpxStems(on root: SCNNode) {
        if root.childNode(withName: "htRpxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrambledEggSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRpxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrambledEggSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRpxBees(on root: SCNNode) {
        if root.childNode(withName: "htRpxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrambledEggSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpxDew(on root: SCNNode) {
        if root.childNode(withName: "htRpxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrambledEggSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRpxGrass(on root: SCNNode) {
        if root.childNode(withName: "htRpxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrambledEggSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRpxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRpxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrambledEggSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpxStone(on root: SCNNode) {
        if root.childNode(withName: "htRpxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrambledEggSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpxSoil(on root: SCNNode) {
        if root.childNode(withName: "htRpxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrambledEggSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpxCloth(on root: SCNNode) {
        if root.childNode(withName: "htRpxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrambledEggSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpxBase(on root: SCNNode) {
        if root.childNode(withName: "htRpxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrambledEggSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpxShadow(on root: SCNNode) {
        if root.childNode(withName: "htRpxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpxShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrambledEggSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrambledEggSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
