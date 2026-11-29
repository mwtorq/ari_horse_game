import SceneKit
import UIKit

/// Soft HT SoftArchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPciBlooms(on: root)
        addPciStems(on: root)
        addPciLeaves(on: root)
        addPciBees(on: root)
        addPciDew(on: root)
        addPciGrass(on: root)
        addPciButterfly(on: root)
        addPciStone(on: root)
        addPciSoil(on: root)
        addPciCloth(on: root)
        addPciBase(on: root)
        addPciShadow(on: root)
        polishSoftArchMossCrestMaterials(on: root)
    }

    private static func addPciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softArchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPciStems(on root: SCNNode) {
        if root.childNode(withName: "htPciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softArchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softArchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPciBees(on root: SCNNode) {
        if root.childNode(withName: "htPciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softArchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPciDew(on root: SCNNode) {
        if root.childNode(withName: "htPciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softArchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPciGrass(on root: SCNNode) {
        if root.childNode(withName: "htPciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softArchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softArchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPciStone(on root: SCNNode) {
        if root.childNode(withName: "htPciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softArchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPciSoil(on root: SCNNode) {
        if root.childNode(withName: "htPciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPciCloth(on root: SCNNode) {
        if root.childNode(withName: "htPciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPciBase(on root: SCNNode) {
        if root.childNode(withName: "htPciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPciShadow(on root: SCNNode) {
        if root.childNode(withName: "htPciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
