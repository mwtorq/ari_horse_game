import SceneKit
import UIKit

/// Soft HT SoftCrestSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVHBlooms(on: root)
        addJVHStems(on: root)
        addJVHLeaves(on: root)
        addJVHBees(on: root)
        addJVHDew(on: root)
        addJVHGrass(on: root)
        addJVHButterfly(on: root)
        addJVHStone(on: root)
        addJVHSoil(on: root)
        addJVHCloth(on: root)
        addJVHBase(on: root)
        addJVHShadow(on: root)
        polishSoftCrestSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVHStems(on root: SCNNode) {
        if root.childNode(withName: "htJVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVHBees(on root: SCNNode) {
        if root.childNode(withName: "htJVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVHDew(on root: SCNNode) {
        if root.childNode(withName: "htJVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVHStone(on root: SCNNode) {
        if root.childNode(withName: "htJVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVHBase(on root: SCNNode) {
        if root.childNode(withName: "htJVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
