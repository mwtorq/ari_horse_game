import SceneKit
import UIKit

/// Soft HT SoftHardstemBulrushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardstemBulrushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPggBlooms(on: root)
        addPggStems(on: root)
        addPggLeaves(on: root)
        addPggBees(on: root)
        addPggDew(on: root)
        addPggGrass(on: root)
        addPggButterfly(on: root)
        addPggStone(on: root)
        addPggSoil(on: root)
        addPggCloth(on: root)
        addPggBase(on: root)
        addPggShadow(on: root)
        polishSoftHardstemBulrushCrestMaterials(on: root)
    }

    private static func addPggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardstemBulrushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPggStems(on root: SCNNode) {
        if root.childNode(withName: "htPggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardstemBulrushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardstemBulrushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPggBees(on root: SCNNode) {
        if root.childNode(withName: "htPggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardstemBulrushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPggDew(on root: SCNNode) {
        if root.childNode(withName: "htPggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardstemBulrushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPggGrass(on root: SCNNode) {
        if root.childNode(withName: "htPggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardstemBulrushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardstemBulrushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPggStone(on root: SCNNode) {
        if root.childNode(withName: "htPggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardstemBulrushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPggSoil(on root: SCNNode) {
        if root.childNode(withName: "htPggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardstemBulrushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPggCloth(on root: SCNNode) {
        if root.childNode(withName: "htPggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardstemBulrushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPggBase(on root: SCNNode) {
        if root.childNode(withName: "htPggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardstemBulrushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPggShadow(on root: SCNNode) {
        if root.childNode(withName: "htPggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPggShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardstemBulrushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardstemBulrushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
