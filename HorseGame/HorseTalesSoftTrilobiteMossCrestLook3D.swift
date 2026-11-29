import SceneKit
import UIKit

/// Soft HT SoftTrilobiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrilobiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGeiBlooms(on: root)
        addGeiStems(on: root)
        addGeiLeaves(on: root)
        addGeiBees(on: root)
        addGeiDew(on: root)
        addGeiGrass(on: root)
        addGeiButterfly(on: root)
        addGeiStone(on: root)
        addGeiSoil(on: root)
        addGeiCloth(on: root)
        addGeiBase(on: root)
        addGeiShadow(on: root)
        polishSoftTrilobiteMossCrestMaterials(on: root)
    }

    private static func addGeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrilobiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGeiStems(on root: SCNNode) {
        if root.childNode(withName: "htGeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrilobiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrilobiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGeiBees(on root: SCNNode) {
        if root.childNode(withName: "htGeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrilobiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGeiDew(on root: SCNNode) {
        if root.childNode(withName: "htGeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrilobiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrilobiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrilobiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGeiStone(on root: SCNNode) {
        if root.childNode(withName: "htGeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrilobiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrilobiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrilobiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGeiBase(on root: SCNNode) {
        if root.childNode(withName: "htGeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrilobiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGeiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrilobiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrilobiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
