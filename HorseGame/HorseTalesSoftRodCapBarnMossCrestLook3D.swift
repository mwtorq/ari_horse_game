import SceneKit
import UIKit

/// Soft HT SoftRodCapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodCapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJHBlooms(on: root)
        addKJHStems(on: root)
        addKJHLeaves(on: root)
        addKJHBees(on: root)
        addKJHDew(on: root)
        addKJHGrass(on: root)
        addKJHButterfly(on: root)
        addKJHStone(on: root)
        addKJHSoil(on: root)
        addKJHCloth(on: root)
        addKJHBase(on: root)
        addKJHShadow(on: root)
        polishSoftRodCapBarnMossCrestMaterials(on: root)
    }

    private static func addKJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodCapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJHStems(on root: SCNNode) {
        if root.childNode(withName: "htKJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodCapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodCapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJHBees(on root: SCNNode) {
        if root.childNode(withName: "htKJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodCapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJHDew(on root: SCNNode) {
        if root.childNode(withName: "htKJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodCapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodCapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodCapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJHStone(on root: SCNNode) {
        if root.childNode(withName: "htKJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodCapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodCapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodCapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJHBase(on root: SCNNode) {
        if root.childNode(withName: "htKJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodCapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodCapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodCapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
