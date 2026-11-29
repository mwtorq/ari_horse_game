import SceneKit
import UIKit

/// Soft HT SoftMoaPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoaPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOHBlooms(on: root)
        addBOHStems(on: root)
        addBOHLeaves(on: root)
        addBOHBees(on: root)
        addBOHDew(on: root)
        addBOHGrass(on: root)
        addBOHButterfly(on: root)
        addBOHStone(on: root)
        addBOHSoil(on: root)
        addBOHCloth(on: root)
        addBOHBase(on: root)
        addBOHShadow(on: root)
        polishSoftMoaPenMossCrestMaterials(on: root)
    }

    private static func addBOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoaPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOHStems(on root: SCNNode) {
        if root.childNode(withName: "htBOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoaPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoaPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOHBees(on root: SCNNode) {
        if root.childNode(withName: "htBOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoaPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOHDew(on root: SCNNode) {
        if root.childNode(withName: "htBOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoaPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoaPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoaPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOHStone(on root: SCNNode) {
        if root.childNode(withName: "htBOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoaPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoaPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoaPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOHBase(on root: SCNNode) {
        if root.childNode(withName: "htBOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoaPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoaPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoaPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
