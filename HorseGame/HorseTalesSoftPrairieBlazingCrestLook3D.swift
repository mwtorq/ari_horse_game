import SceneKit
import UIKit

/// Soft HT SoftPrairieBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbcBlooms(on: root)
        addPbcStems(on: root)
        addPbcLeaves(on: root)
        addPbcBees(on: root)
        addPbcDew(on: root)
        addPbcGrass(on: root)
        addPbcButterfly(on: root)
        addPbcStone(on: root)
        addPbcSoil(on: root)
        addPbcCloth(on: root)
        addPbcBase(on: root)
        addPbcShadow(on: root)
        polishSoftPrairieBlazingCrestMaterials(on: root)
    }

    private static func addPbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbcStems(on root: SCNNode) {
        if root.childNode(withName: "htPbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbcBees(on root: SCNNode) {
        if root.childNode(withName: "htPbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbcDew(on root: SCNNode) {
        if root.childNode(withName: "htPbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbcStone(on root: SCNNode) {
        if root.childNode(withName: "htPbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPrairieBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPrairieBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbcBase(on root: SCNNode) {
        if root.childNode(withName: "htPbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPrairieBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPrairieBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
