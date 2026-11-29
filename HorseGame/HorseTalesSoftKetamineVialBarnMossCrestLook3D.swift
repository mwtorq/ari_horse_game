import SceneKit
import UIKit

/// Soft HT SoftKetamineVialBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKetamineVialBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHHBlooms(on: root)
        addGHHStems(on: root)
        addGHHLeaves(on: root)
        addGHHBees(on: root)
        addGHHDew(on: root)
        addGHHGrass(on: root)
        addGHHButterfly(on: root)
        addGHHStone(on: root)
        addGHHSoil(on: root)
        addGHHCloth(on: root)
        addGHHBase(on: root)
        addGHHShadow(on: root)
        polishSoftKetamineVialBarnMossCrestMaterials(on: root)
    }

    private static func addGHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKetamineVialBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHHStems(on root: SCNNode) {
        if root.childNode(withName: "htGHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKetamineVialBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKetamineVialBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHHBees(on root: SCNNode) {
        if root.childNode(withName: "htGHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKetamineVialBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHHDew(on root: SCNNode) {
        if root.childNode(withName: "htGHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKetamineVialBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKetamineVialBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKetamineVialBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHHStone(on root: SCNNode) {
        if root.childNode(withName: "htGHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKetamineVialBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKetamineVialBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKetamineVialBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHHBase(on root: SCNNode) {
        if root.childNode(withName: "htGHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKetamineVialBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKetamineVialBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKetamineVialBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
