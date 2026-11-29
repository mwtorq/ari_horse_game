import SceneKit
import UIKit

/// Soft HT SoftDowitcherNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDowitcherNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMHBlooms(on: root)
        addBMHStems(on: root)
        addBMHLeaves(on: root)
        addBMHBees(on: root)
        addBMHDew(on: root)
        addBMHGrass(on: root)
        addBMHButterfly(on: root)
        addBMHStone(on: root)
        addBMHSoil(on: root)
        addBMHCloth(on: root)
        addBMHBase(on: root)
        addBMHShadow(on: root)
        polishSoftDowitcherNestMossCrestMaterials(on: root)
    }

    private static func addBMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDowitcherNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMHStems(on root: SCNNode) {
        if root.childNode(withName: "htBMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDowitcherNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDowitcherNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMHBees(on root: SCNNode) {
        if root.childNode(withName: "htBMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDowitcherNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMHDew(on root: SCNNode) {
        if root.childNode(withName: "htBMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDowitcherNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDowitcherNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDowitcherNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMHStone(on root: SCNNode) {
        if root.childNode(withName: "htBMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDowitcherNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDowitcherNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDowitcherNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMHBase(on root: SCNNode) {
        if root.childNode(withName: "htBMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDowitcherNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDowitcherNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDowitcherNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
