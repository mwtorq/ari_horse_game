import SceneKit
import UIKit

/// Soft HT SoftCrossTieCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDHBlooms(on: root)
        addHDHStems(on: root)
        addHDHLeaves(on: root)
        addHDHBees(on: root)
        addHDHDew(on: root)
        addHDHGrass(on: root)
        addHDHButterfly(on: root)
        addHDHStone(on: root)
        addHDHSoil(on: root)
        addHDHCloth(on: root)
        addHDHBase(on: root)
        addHDHShadow(on: root)
        polishSoftCrossTieCombMossCrestMaterials(on: root)
    }

    private static func addHDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDHStems(on root: SCNNode) {
        if root.childNode(withName: "htHDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDHBees(on root: SCNNode) {
        if root.childNode(withName: "htHDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDHDew(on root: SCNNode) {
        if root.childNode(withName: "htHDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDHStone(on root: SCNNode) {
        if root.childNode(withName: "htHDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDHBase(on root: SCNNode) {
        if root.childNode(withName: "htHDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
