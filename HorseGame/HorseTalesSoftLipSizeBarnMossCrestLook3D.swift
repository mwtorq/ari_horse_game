import SceneKit
import UIKit

/// Soft HT SoftLipSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLHBlooms(on: root)
        addKLHStems(on: root)
        addKLHLeaves(on: root)
        addKLHBees(on: root)
        addKLHDew(on: root)
        addKLHGrass(on: root)
        addKLHButterfly(on: root)
        addKLHStone(on: root)
        addKLHSoil(on: root)
        addKLHCloth(on: root)
        addKLHBase(on: root)
        addKLHShadow(on: root)
        polishSoftLipSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLHStems(on root: SCNNode) {
        if root.childNode(withName: "htKLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLHBees(on root: SCNNode) {
        if root.childNode(withName: "htKLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLHDew(on root: SCNNode) {
        if root.childNode(withName: "htKLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLHStone(on root: SCNNode) {
        if root.childNode(withName: "htKLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLHBase(on root: SCNNode) {
        if root.childNode(withName: "htKLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
