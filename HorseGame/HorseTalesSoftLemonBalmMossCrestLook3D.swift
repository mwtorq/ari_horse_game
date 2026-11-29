import SceneKit
import UIKit

/// Soft HT SoftLemonBalmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonBalmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAekBlooms(on: root)
        addAekStems(on: root)
        addAekLeaves(on: root)
        addAekBees(on: root)
        addAekDew(on: root)
        addAekGrass(on: root)
        addAekButterfly(on: root)
        addAekStone(on: root)
        addAekSoil(on: root)
        addAekCloth(on: root)
        addAekBase(on: root)
        addAekShadow(on: root)
        polishSoftLemonBalmMossCrestMaterials(on: root)
    }

    private static func addAekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonBalmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAekStems(on root: SCNNode) {
        if root.childNode(withName: "htAekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonBalmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonBalmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAekBees(on root: SCNNode) {
        if root.childNode(withName: "htAekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonBalmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAekDew(on root: SCNNode) {
        if root.childNode(withName: "htAekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonBalmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAekGrass(on root: SCNNode) {
        if root.childNode(withName: "htAekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonBalmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonBalmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAekStone(on root: SCNNode) {
        if root.childNode(withName: "htAekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonBalmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAekSoil(on root: SCNNode) {
        if root.childNode(withName: "htAekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLemonBalmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAekCloth(on root: SCNNode) {
        if root.childNode(withName: "htAekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLemonBalmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAekBase(on root: SCNNode) {
        if root.childNode(withName: "htAekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLemonBalmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAekShadow(on root: SCNNode) {
        if root.childNode(withName: "htAekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAekShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLemonBalmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonBalmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
