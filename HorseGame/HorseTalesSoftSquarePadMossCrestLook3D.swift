import SceneKit
import UIKit

/// Soft HT SoftSquarePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquarePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUIBlooms(on: root)
        addBUIStems(on: root)
        addBUILeaves(on: root)
        addBUIBees(on: root)
        addBUIDew(on: root)
        addBUIGrass(on: root)
        addBUIButterfly(on: root)
        addBUIStone(on: root)
        addBUISoil(on: root)
        addBUICloth(on: root)
        addBUIBase(on: root)
        addBUIShadow(on: root)
        polishSoftSquarePadMossCrestMaterials(on: root)
    }

    private static func addBUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquarePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUIStems(on root: SCNNode) {
        if root.childNode(withName: "htBUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquarePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquarePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUIBees(on root: SCNNode) {
        if root.childNode(withName: "htBUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquarePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUIDew(on root: SCNNode) {
        if root.childNode(withName: "htBUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquarePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquarePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquarePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUIStone(on root: SCNNode) {
        if root.childNode(withName: "htBUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquarePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUISoil(on root: SCNNode) {
        if root.childNode(withName: "htBUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquarePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUICloth(on root: SCNNode) {
        if root.childNode(withName: "htBUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquarePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUIBase(on root: SCNNode) {
        if root.childNode(withName: "htBUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquarePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquarePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquarePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
