import SceneKit
import UIKit

/// Soft HT SoftCoralSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpwBlooms(on: root)
        addPpwStems(on: root)
        addPpwLeaves(on: root)
        addPpwBees(on: root)
        addPpwDew(on: root)
        addPpwGrass(on: root)
        addPpwButterfly(on: root)
        addPpwStone(on: root)
        addPpwSoil(on: root)
        addPpwCloth(on: root)
        addPpwBase(on: root)
        addPpwShadow(on: root)
        polishSoftCoralSlimeCrestMaterials(on: root)
    }

    private static func addPpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpwStems(on root: SCNNode) {
        if root.childNode(withName: "htPpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpwBees(on root: SCNNode) {
        if root.childNode(withName: "htPpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpwDew(on root: SCNNode) {
        if root.childNode(withName: "htPpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpwStone(on root: SCNNode) {
        if root.childNode(withName: "htPpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoralSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoralSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpwBase(on root: SCNNode) {
        if root.childNode(withName: "htPpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoralSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoralSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
