import SceneKit
import UIKit

/// Soft HT SoftRodClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJKBlooms(on: root)
        addKJKStems(on: root)
        addKJKLeaves(on: root)
        addKJKBees(on: root)
        addKJKDew(on: root)
        addKJKGrass(on: root)
        addKJKButterfly(on: root)
        addKJKStone(on: root)
        addKJKSoil(on: root)
        addKJKCloth(on: root)
        addKJKBase(on: root)
        addKJKShadow(on: root)
        polishSoftRodClipBarnMossCrestMaterials(on: root)
    }

    private static func addKJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJKStems(on root: SCNNode) {
        if root.childNode(withName: "htKJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJKBees(on root: SCNNode) {
        if root.childNode(withName: "htKJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJKDew(on root: SCNNode) {
        if root.childNode(withName: "htKJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJKStone(on root: SCNNode) {
        if root.childNode(withName: "htKJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJKBase(on root: SCNNode) {
        if root.childNode(withName: "htKJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
