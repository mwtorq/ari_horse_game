import SceneKit
import UIKit

/// Soft HT SoftBuggyShaftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuggyShaftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWHBlooms(on: root)
        addBWHStems(on: root)
        addBWHLeaves(on: root)
        addBWHBees(on: root)
        addBWHDew(on: root)
        addBWHGrass(on: root)
        addBWHButterfly(on: root)
        addBWHStone(on: root)
        addBWHSoil(on: root)
        addBWHCloth(on: root)
        addBWHBase(on: root)
        addBWHShadow(on: root)
        polishSoftBuggyShaftMossCrestMaterials(on: root)
    }

    private static func addBWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuggyShaftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWHStems(on root: SCNNode) {
        if root.childNode(withName: "htBWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuggyShaftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuggyShaftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWHBees(on root: SCNNode) {
        if root.childNode(withName: "htBWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuggyShaftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWHDew(on root: SCNNode) {
        if root.childNode(withName: "htBWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuggyShaftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuggyShaftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuggyShaftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWHStone(on root: SCNNode) {
        if root.childNode(withName: "htBWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuggyShaftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuggyShaftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuggyShaftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWHBase(on root: SCNNode) {
        if root.childNode(withName: "htBWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuggyShaftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuggyShaftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuggyShaftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
