import SceneKit
import UIKit

/// Soft HT SoftEndureFlyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEndureFlyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGHBlooms(on: root)
        addFGHStems(on: root)
        addFGHLeaves(on: root)
        addFGHBees(on: root)
        addFGHDew(on: root)
        addFGHGrass(on: root)
        addFGHButterfly(on: root)
        addFGHStone(on: root)
        addFGHSoil(on: root)
        addFGHCloth(on: root)
        addFGHBase(on: root)
        addFGHShadow(on: root)
        polishSoftEndureFlyBarnMossCrestMaterials(on: root)
    }

    private static func addFGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEndureFlyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGHStems(on root: SCNNode) {
        if root.childNode(withName: "htFGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEndureFlyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEndureFlyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGHBees(on root: SCNNode) {
        if root.childNode(withName: "htFGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEndureFlyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGHDew(on root: SCNNode) {
        if root.childNode(withName: "htFGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEndureFlyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEndureFlyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEndureFlyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGHStone(on root: SCNNode) {
        if root.childNode(withName: "htFGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEndureFlyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEndureFlyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEndureFlyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGHBase(on root: SCNNode) {
        if root.childNode(withName: "htFGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEndureFlyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEndureFlyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEndureFlyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
