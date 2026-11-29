import SceneKit
import UIKit

/// Soft HT SoftHoeOscillatingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoeOscillatingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMHBlooms(on: root)
        addDMHStems(on: root)
        addDMHLeaves(on: root)
        addDMHBees(on: root)
        addDMHDew(on: root)
        addDMHGrass(on: root)
        addDMHButterfly(on: root)
        addDMHStone(on: root)
        addDMHSoil(on: root)
        addDMHCloth(on: root)
        addDMHBase(on: root)
        addDMHShadow(on: root)
        polishSoftHoeOscillatingMossCrestMaterials(on: root)
    }

    private static func addDMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoeOscillatingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMHStems(on root: SCNNode) {
        if root.childNode(withName: "htDMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoeOscillatingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoeOscillatingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMHBees(on root: SCNNode) {
        if root.childNode(withName: "htDMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoeOscillatingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMHDew(on root: SCNNode) {
        if root.childNode(withName: "htDMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoeOscillatingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoeOscillatingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoeOscillatingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMHStone(on root: SCNNode) {
        if root.childNode(withName: "htDMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoeOscillatingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoeOscillatingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoeOscillatingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMHBase(on root: SCNNode) {
        if root.childNode(withName: "htDMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoeOscillatingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoeOscillatingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoeOscillatingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
