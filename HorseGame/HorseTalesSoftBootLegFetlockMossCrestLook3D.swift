import SceneKit
import UIKit

/// Soft HT SoftBootLegFetlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegFetlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSYBlooms(on: root)
        addHSYStems(on: root)
        addHSYLeaves(on: root)
        addHSYBees(on: root)
        addHSYDew(on: root)
        addHSYGrass(on: root)
        addHSYButterfly(on: root)
        addHSYStone(on: root)
        addHSYSoil(on: root)
        addHSYCloth(on: root)
        addHSYBase(on: root)
        addHSYShadow(on: root)
        polishSoftBootLegFetlockMossCrestMaterials(on: root)
    }

    private static func addHSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegFetlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSYStems(on root: SCNNode) {
        if root.childNode(withName: "htHSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegFetlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegFetlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSYBees(on root: SCNNode) {
        if root.childNode(withName: "htHSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegFetlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSYDew(on root: SCNNode) {
        if root.childNode(withName: "htHSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegFetlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegFetlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegFetlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSYStone(on root: SCNNode) {
        if root.childNode(withName: "htHSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegFetlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegFetlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegFetlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSYBase(on root: SCNNode) {
        if root.childNode(withName: "htHSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegFetlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegFetlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegFetlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
