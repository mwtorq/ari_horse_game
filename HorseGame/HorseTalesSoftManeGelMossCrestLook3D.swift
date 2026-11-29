import SceneKit
import UIKit

/// Soft HT SoftManeGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCKBlooms(on: root)
        addBCKStems(on: root)
        addBCKLeaves(on: root)
        addBCKBees(on: root)
        addBCKDew(on: root)
        addBCKGrass(on: root)
        addBCKButterfly(on: root)
        addBCKStone(on: root)
        addBCKSoil(on: root)
        addBCKCloth(on: root)
        addBCKBase(on: root)
        addBCKShadow(on: root)
        polishSoftManeGelMossCrestMaterials(on: root)
    }

    private static func addBCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCKStems(on root: SCNNode) {
        if root.childNode(withName: "htBCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCKBees(on root: SCNNode) {
        if root.childNode(withName: "htBCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCKDew(on root: SCNNode) {
        if root.childNode(withName: "htBCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCKStone(on root: SCNNode) {
        if root.childNode(withName: "htBCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManeGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManeGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCKBase(on root: SCNNode) {
        if root.childNode(withName: "htBCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManeGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManeGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
