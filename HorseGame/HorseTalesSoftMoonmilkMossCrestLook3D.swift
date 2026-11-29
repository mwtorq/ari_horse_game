import SceneKit
import UIKit

/// Soft HT SoftMoonmilkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoonmilkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKgyBlooms(on: root)
        addKgyStems(on: root)
        addKgyLeaves(on: root)
        addKgyBees(on: root)
        addKgyDew(on: root)
        addKgyGrass(on: root)
        addKgyButterfly(on: root)
        addKgyStone(on: root)
        addKgySoil(on: root)
        addKgyCloth(on: root)
        addKgyBase(on: root)
        addKgyShadow(on: root)
        polishSoftMoonmilkMossCrestMaterials(on: root)
    }

    private static func addKgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoonmilkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgyStems(on root: SCNNode) {
        if root.childNode(withName: "htKgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoonmilkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoonmilkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKgyBees(on root: SCNNode) {
        if root.childNode(withName: "htKgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoonmilkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgyDew(on root: SCNNode) {
        if root.childNode(withName: "htKgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoonmilkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htKgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoonmilkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoonmilkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKgyStone(on root: SCNNode) {
        if root.childNode(withName: "htKgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoonmilkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKgySoil(on root: SCNNode) {
        if root.childNode(withName: "htKgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMoonmilkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htKgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMoonmilkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgyBase(on root: SCNNode) {
        if root.childNode(withName: "htKgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMoonmilkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htKgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKgyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMoonmilkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoonmilkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
