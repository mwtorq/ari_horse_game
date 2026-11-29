import SceneKit
import UIKit

/// Soft HT SoftCrownBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGHBlooms(on: root)
        addJGHStems(on: root)
        addJGHLeaves(on: root)
        addJGHBees(on: root)
        addJGHDew(on: root)
        addJGHGrass(on: root)
        addJGHButterfly(on: root)
        addJGHStone(on: root)
        addJGHSoil(on: root)
        addJGHCloth(on: root)
        addJGHBase(on: root)
        addJGHShadow(on: root)
        polishSoftCrownBagBarnMossCrestMaterials(on: root)
    }

    private static func addJGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGHStems(on root: SCNNode) {
        if root.childNode(withName: "htJGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGHBees(on root: SCNNode) {
        if root.childNode(withName: "htJGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGHDew(on root: SCNNode) {
        if root.childNode(withName: "htJGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGHStone(on root: SCNNode) {
        if root.childNode(withName: "htJGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGHBase(on root: SCNNode) {
        if root.childNode(withName: "htJGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
