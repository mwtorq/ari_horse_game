import SceneKit
import UIKit

/// Soft HT SoftManureRakeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureRakeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYHBlooms(on: root)
        addGYHStems(on: root)
        addGYHLeaves(on: root)
        addGYHBees(on: root)
        addGYHDew(on: root)
        addGYHGrass(on: root)
        addGYHButterfly(on: root)
        addGYHStone(on: root)
        addGYHSoil(on: root)
        addGYHCloth(on: root)
        addGYHBase(on: root)
        addGYHShadow(on: root)
        polishSoftManureRakeBarnMossCrestMaterials(on: root)
    }

    private static func addGYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureRakeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYHStems(on root: SCNNode) {
        if root.childNode(withName: "htGYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureRakeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureRakeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYHBees(on root: SCNNode) {
        if root.childNode(withName: "htGYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureRakeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYHDew(on root: SCNNode) {
        if root.childNode(withName: "htGYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureRakeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureRakeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureRakeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYHStone(on root: SCNNode) {
        if root.childNode(withName: "htGYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureRakeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureRakeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureRakeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYHBase(on root: SCNNode) {
        if root.childNode(withName: "htGYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureRakeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureRakeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureRakeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
