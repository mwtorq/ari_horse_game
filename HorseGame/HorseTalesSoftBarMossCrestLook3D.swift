import SceneKit
import UIKit

/// Soft HT SoftBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKciBlooms(on: root)
        addKciStems(on: root)
        addKciLeaves(on: root)
        addKciBees(on: root)
        addKciDew(on: root)
        addKciGrass(on: root)
        addKciButterfly(on: root)
        addKciStone(on: root)
        addKciSoil(on: root)
        addKciCloth(on: root)
        addKciBase(on: root)
        addKciShadow(on: root)
        polishSoftBarMossCrestMaterials(on: root)
    }

    private static func addKciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKciStems(on root: SCNNode) {
        if root.childNode(withName: "htKciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKciBees(on root: SCNNode) {
        if root.childNode(withName: "htKciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKciDew(on root: SCNNode) {
        if root.childNode(withName: "htKciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKciGrass(on root: SCNNode) {
        if root.childNode(withName: "htKciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKciStone(on root: SCNNode) {
        if root.childNode(withName: "htKciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKciSoil(on root: SCNNode) {
        if root.childNode(withName: "htKciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKciCloth(on root: SCNNode) {
        if root.childNode(withName: "htKciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKciBase(on root: SCNNode) {
        if root.childNode(withName: "htKciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKciShadow(on root: SCNNode) {
        if root.childNode(withName: "htKciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
