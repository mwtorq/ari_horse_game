import SceneKit
import UIKit

/// Soft HT SoftKnollBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnollBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKnlBlooms(on: root)
        addKnlStems(on: root)
        addKnlLeaves(on: root)
        addKnlBees(on: root)
        addKnlDew(on: root)
        addKnlGrass(on: root)
        addKnlButterfly(on: root)
        addKnlStone(on: root)
        addKnlSoil(on: root)
        addKnlCloth(on: root)
        addKnlBase(on: root)
        addKnlShadow(on: root)
        polishSoftKnollBlazingCrestMaterials(on: root)
    }

    private static func addKnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnollBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnlStems(on root: SCNNode) {
        if root.childNode(withName: "htKnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnollBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnollBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKnlBees(on root: SCNNode) {
        if root.childNode(withName: "htKnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnollBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnlDew(on root: SCNNode) {
        if root.childNode(withName: "htKnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnollBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htKnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnollBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnollBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnlStone(on root: SCNNode) {
        if root.childNode(withName: "htKnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnollBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htKnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htKnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnlBase(on root: SCNNode) {
        if root.childNode(withName: "htKnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htKnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnlShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnollBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
