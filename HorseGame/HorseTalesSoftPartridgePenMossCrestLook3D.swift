import SceneKit
import UIKit

/// Soft HT SoftPartridgePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPartridgePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNCBlooms(on: root)
        addBNCStems(on: root)
        addBNCLeaves(on: root)
        addBNCBees(on: root)
        addBNCDew(on: root)
        addBNCGrass(on: root)
        addBNCButterfly(on: root)
        addBNCStone(on: root)
        addBNCSoil(on: root)
        addBNCCloth(on: root)
        addBNCBase(on: root)
        addBNCShadow(on: root)
        polishSoftPartridgePenMossCrestMaterials(on: root)
    }

    private static func addBNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPartridgePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNCStems(on root: SCNNode) {
        if root.childNode(withName: "htBNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPartridgePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPartridgePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNCBees(on root: SCNNode) {
        if root.childNode(withName: "htBNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPartridgePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNCDew(on root: SCNNode) {
        if root.childNode(withName: "htBNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPartridgePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPartridgePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPartridgePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNCStone(on root: SCNNode) {
        if root.childNode(withName: "htBNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPartridgePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNCBase(on root: SCNNode) {
        if root.childNode(withName: "htBNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNCShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPartridgePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
