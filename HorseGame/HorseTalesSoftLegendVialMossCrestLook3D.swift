import SceneKit
import UIKit

/// Soft HT SoftLegendVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLegendVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEHBlooms(on: root)
        addFEHStems(on: root)
        addFEHLeaves(on: root)
        addFEHBees(on: root)
        addFEHDew(on: root)
        addFEHGrass(on: root)
        addFEHButterfly(on: root)
        addFEHStone(on: root)
        addFEHSoil(on: root)
        addFEHCloth(on: root)
        addFEHBase(on: root)
        addFEHShadow(on: root)
        polishSoftLegendVialMossCrestMaterials(on: root)
    }

    private static func addFEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLegendVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEHStems(on root: SCNNode) {
        if root.childNode(withName: "htFEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLegendVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLegendVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEHBees(on root: SCNNode) {
        if root.childNode(withName: "htFEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLegendVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEHDew(on root: SCNNode) {
        if root.childNode(withName: "htFEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLegendVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLegendVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLegendVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEHStone(on root: SCNNode) {
        if root.childNode(withName: "htFEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLegendVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegendVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegendVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEHBase(on root: SCNNode) {
        if root.childNode(withName: "htFEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegendVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegendVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLegendVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
