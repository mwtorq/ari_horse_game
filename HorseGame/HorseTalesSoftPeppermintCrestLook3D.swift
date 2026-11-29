import SceneKit
import UIKit

/// Soft HT SoftPeppermintCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppermintCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpnBlooms(on: root)
        addPpnStems(on: root)
        addPpnLeaves(on: root)
        addPpnBees(on: root)
        addPpnDew(on: root)
        addPpnGrass(on: root)
        addPpnButterfly(on: root)
        addPpnStone(on: root)
        addPpnSoil(on: root)
        addPpnCloth(on: root)
        addPpnBase(on: root)
        addPpnShadow(on: root)
        polishSoftPeppermintCrestMaterials(on: root)
    }

    private static func addPpnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppermintCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpnStems(on root: SCNNode) {
        if root.childNode(withName: "htPpnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppermintCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppermintCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpnBees(on root: SCNNode) {
        if root.childNode(withName: "htPpnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppermintCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpnDew(on root: SCNNode) {
        if root.childNode(withName: "htPpnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppermintCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpnGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppermintCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppermintCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpnStone(on root: SCNNode) {
        if root.childNode(withName: "htPpnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppermintCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpnSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpnCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpnBase(on root: SCNNode) {
        if root.childNode(withName: "htPpnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpnShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppermintCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
