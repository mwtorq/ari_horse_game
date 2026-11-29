import SceneKit
import UIKit

/// Soft HT SoftRimBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHKBlooms(on: root)
        addKHKStems(on: root)
        addKHKLeaves(on: root)
        addKHKBees(on: root)
        addKHKDew(on: root)
        addKHKGrass(on: root)
        addKHKButterfly(on: root)
        addKHKStone(on: root)
        addKHKSoil(on: root)
        addKHKCloth(on: root)
        addKHKBase(on: root)
        addKHKShadow(on: root)
        polishSoftRimBrushMossCrestMaterials(on: root)
    }

    private static func addKHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHKStems(on root: SCNNode) {
        if root.childNode(withName: "htKHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHKBees(on root: SCNNode) {
        if root.childNode(withName: "htKHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHKDew(on root: SCNNode) {
        if root.childNode(withName: "htKHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHKStone(on root: SCNNode) {
        if root.childNode(withName: "htKHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHKBase(on root: SCNNode) {
        if root.childNode(withName: "htKHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
