import SceneKit
import UIKit

/// Soft HT SoftUrfaBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrfaBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIyyBlooms(on: root)
        addIyyStems(on: root)
        addIyyLeaves(on: root)
        addIyyBees(on: root)
        addIyyDew(on: root)
        addIyyGrass(on: root)
        addIyyButterfly(on: root)
        addIyyStone(on: root)
        addIyySoil(on: root)
        addIyyCloth(on: root)
        addIyyBase(on: root)
        addIyyShadow(on: root)
        polishSoftUrfaBloomCrestMaterials(on: root)
    }

    private static func addIyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrfaBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIyyStems(on root: SCNNode) {
        if root.childNode(withName: "htIyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrfaBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrfaBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIyyBees(on root: SCNNode) {
        if root.childNode(withName: "htIyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrfaBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIyyDew(on root: SCNNode) {
        if root.childNode(withName: "htIyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrfaBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htIyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrfaBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrfaBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIyyStone(on root: SCNNode) {
        if root.childNode(withName: "htIyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrfaBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIyySoil(on root: SCNNode) {
        if root.childNode(withName: "htIyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUrfaBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htIyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUrfaBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIyyBase(on root: SCNNode) {
        if root.childNode(withName: "htIyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUrfaBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htIyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIyyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUrfaBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrfaBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
