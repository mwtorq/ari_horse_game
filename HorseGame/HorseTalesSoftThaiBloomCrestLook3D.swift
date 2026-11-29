import SceneKit
import UIKit

/// Soft HT SoftThaiBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThaiBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPyyBlooms(on: root)
        addPyyStems(on: root)
        addPyyLeaves(on: root)
        addPyyBees(on: root)
        addPyyDew(on: root)
        addPyyGrass(on: root)
        addPyyButterfly(on: root)
        addPyyStone(on: root)
        addPyySoil(on: root)
        addPyyCloth(on: root)
        addPyyBase(on: root)
        addPyyShadow(on: root)
        polishSoftThaiBloomCrestMaterials(on: root)
    }

    private static func addPyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThaiBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPyyStems(on root: SCNNode) {
        if root.childNode(withName: "htPyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThaiBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThaiBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPyyBees(on root: SCNNode) {
        if root.childNode(withName: "htPyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThaiBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPyyDew(on root: SCNNode) {
        if root.childNode(withName: "htPyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThaiBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htPyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThaiBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThaiBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPyyStone(on root: SCNNode) {
        if root.childNode(withName: "htPyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThaiBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPyySoil(on root: SCNNode) {
        if root.childNode(withName: "htPyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThaiBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htPyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThaiBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPyyBase(on root: SCNNode) {
        if root.childNode(withName: "htPyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThaiBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htPyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPyyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThaiBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThaiBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
