import SceneKit
import UIKit

/// Soft HT SoftUrfaBiberCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrfaBiberCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmmBlooms(on: root)
        addGmmStems(on: root)
        addGmmLeaves(on: root)
        addGmmBees(on: root)
        addGmmDew(on: root)
        addGmmGrass(on: root)
        addGmmButterfly(on: root)
        addGmmStone(on: root)
        addGmmSoil(on: root)
        addGmmCloth(on: root)
        addGmmBase(on: root)
        addGmmShadow(on: root)
        polishSoftUrfaBiberCrestMaterials(on: root)
    }

    private static func addGmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrfaBiberCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmmStems(on root: SCNNode) {
        if root.childNode(withName: "htGmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrfaBiberCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrfaBiberCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmmBees(on root: SCNNode) {
        if root.childNode(withName: "htGmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrfaBiberCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmmDew(on root: SCNNode) {
        if root.childNode(withName: "htGmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrfaBiberCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrfaBiberCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrfaBiberCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmmStone(on root: SCNNode) {
        if root.childNode(withName: "htGmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrfaBiberCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaBiberCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaBiberCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmmBase(on root: SCNNode) {
        if root.childNode(withName: "htGmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaBiberCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaBiberCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrfaBiberCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
