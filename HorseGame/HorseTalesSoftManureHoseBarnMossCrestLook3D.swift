import SceneKit
import UIKit

/// Soft HT SoftManureHoseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureHoseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYKBlooms(on: root)
        addGYKStems(on: root)
        addGYKLeaves(on: root)
        addGYKBees(on: root)
        addGYKDew(on: root)
        addGYKGrass(on: root)
        addGYKButterfly(on: root)
        addGYKStone(on: root)
        addGYKSoil(on: root)
        addGYKCloth(on: root)
        addGYKBase(on: root)
        addGYKShadow(on: root)
        polishSoftManureHoseBarnMossCrestMaterials(on: root)
    }

    private static func addGYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureHoseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYKStems(on root: SCNNode) {
        if root.childNode(withName: "htGYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureHoseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureHoseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYKBees(on root: SCNNode) {
        if root.childNode(withName: "htGYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureHoseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYKDew(on root: SCNNode) {
        if root.childNode(withName: "htGYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureHoseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureHoseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureHoseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYKStone(on root: SCNNode) {
        if root.childNode(withName: "htGYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureHoseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureHoseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureHoseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYKBase(on root: SCNNode) {
        if root.childNode(withName: "htGYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureHoseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureHoseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureHoseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
