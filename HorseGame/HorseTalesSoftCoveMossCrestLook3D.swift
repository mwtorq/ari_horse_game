import SceneKit
import UIKit

/// Soft HT SoftCoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFciBlooms(on: root)
        addFciStems(on: root)
        addFciLeaves(on: root)
        addFciBees(on: root)
        addFciDew(on: root)
        addFciGrass(on: root)
        addFciButterfly(on: root)
        addFciStone(on: root)
        addFciSoil(on: root)
        addFciCloth(on: root)
        addFciBase(on: root)
        addFciShadow(on: root)
        polishSoftCoveMossCrestMaterials(on: root)
    }

    private static func addFciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFciStems(on root: SCNNode) {
        if root.childNode(withName: "htFciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFciBees(on root: SCNNode) {
        if root.childNode(withName: "htFciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFciDew(on root: SCNNode) {
        if root.childNode(withName: "htFciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFciGrass(on root: SCNNode) {
        if root.childNode(withName: "htFciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFciStone(on root: SCNNode) {
        if root.childNode(withName: "htFciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFciSoil(on root: SCNNode) {
        if root.childNode(withName: "htFciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFciCloth(on root: SCNNode) {
        if root.childNode(withName: "htFciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFciBase(on root: SCNNode) {
        if root.childNode(withName: "htFciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFciShadow(on root: SCNNode) {
        if root.childNode(withName: "htFciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
