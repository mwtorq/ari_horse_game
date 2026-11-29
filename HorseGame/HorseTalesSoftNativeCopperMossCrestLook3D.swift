import SceneKit
import UIKit

/// Soft HT SoftNativeCopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNativeCopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQyiBlooms(on: root)
        addQyiStems(on: root)
        addQyiLeaves(on: root)
        addQyiBees(on: root)
        addQyiDew(on: root)
        addQyiGrass(on: root)
        addQyiButterfly(on: root)
        addQyiStone(on: root)
        addQyiSoil(on: root)
        addQyiCloth(on: root)
        addQyiBase(on: root)
        addQyiShadow(on: root)
        polishSoftNativeCopperMossCrestMaterials(on: root)
    }

    private static func addQyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNativeCopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyiStems(on root: SCNNode) {
        if root.childNode(withName: "htQyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNativeCopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNativeCopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQyiBees(on root: SCNNode) {
        if root.childNode(withName: "htQyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNativeCopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyiDew(on root: SCNNode) {
        if root.childNode(withName: "htQyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNativeCopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNativeCopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNativeCopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyiStone(on root: SCNNode) {
        if root.childNode(withName: "htQyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNativeCopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNativeCopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNativeCopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyiBase(on root: SCNNode) {
        if root.childNode(withName: "htQyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNativeCopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNativeCopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNativeCopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
