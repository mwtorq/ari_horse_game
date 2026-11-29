import SceneKit
import UIKit

/// Soft HT SoftPalePurpleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalePurpleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpcBlooms(on: root)
        addPpcStems(on: root)
        addPpcLeaves(on: root)
        addPpcBees(on: root)
        addPpcDew(on: root)
        addPpcGrass(on: root)
        addPpcButterfly(on: root)
        addPpcStone(on: root)
        addPpcSoil(on: root)
        addPpcCloth(on: root)
        addPpcBase(on: root)
        addPpcShadow(on: root)
        polishSoftPalePurpleCrestMaterials(on: root)
    }

    private static func addPpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalePurpleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpcStems(on root: SCNNode) {
        if root.childNode(withName: "htPpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalePurpleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalePurpleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpcBees(on root: SCNNode) {
        if root.childNode(withName: "htPpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalePurpleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpcDew(on root: SCNNode) {
        if root.childNode(withName: "htPpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalePurpleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalePurpleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalePurpleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpcStone(on root: SCNNode) {
        if root.childNode(withName: "htPpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalePurpleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpcBase(on root: SCNNode) {
        if root.childNode(withName: "htPpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalePurpleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
