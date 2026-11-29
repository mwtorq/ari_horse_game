import SceneKit
import UIKit

/// Soft HT SoftClearCoatGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClearCoatGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOHBlooms(on: root)
        addEOHStems(on: root)
        addEOHLeaves(on: root)
        addEOHBees(on: root)
        addEOHDew(on: root)
        addEOHGrass(on: root)
        addEOHButterfly(on: root)
        addEOHStone(on: root)
        addEOHSoil(on: root)
        addEOHCloth(on: root)
        addEOHBase(on: root)
        addEOHShadow(on: root)
        polishSoftClearCoatGunMossCrestMaterials(on: root)
    }

    private static func addEOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softClearCoatGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOHStems(on root: SCNNode) {
        if root.childNode(withName: "htEOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softClearCoatGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softClearCoatGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOHBees(on root: SCNNode) {
        if root.childNode(withName: "htEOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softClearCoatGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOHDew(on root: SCNNode) {
        if root.childNode(withName: "htEOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softClearCoatGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softClearCoatGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softClearCoatGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOHStone(on root: SCNNode) {
        if root.childNode(withName: "htEOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softClearCoatGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClearCoatGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClearCoatGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOHBase(on root: SCNNode) {
        if root.childNode(withName: "htEOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClearCoatGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClearCoatGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClearCoatGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
