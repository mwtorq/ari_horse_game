import SceneKit
import UIKit

/// Soft HT SoftViseClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViseClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKHBlooms(on: root)
        addDKHStems(on: root)
        addDKHLeaves(on: root)
        addDKHBees(on: root)
        addDKHDew(on: root)
        addDKHGrass(on: root)
        addDKHButterfly(on: root)
        addDKHStone(on: root)
        addDKHSoil(on: root)
        addDKHCloth(on: root)
        addDKHBase(on: root)
        addDKHShadow(on: root)
        polishSoftViseClampMossCrestMaterials(on: root)
    }

    private static func addDKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softViseClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKHStems(on root: SCNNode) {
        if root.childNode(withName: "htDKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softViseClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softViseClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKHBees(on root: SCNNode) {
        if root.childNode(withName: "htDKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softViseClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKHDew(on root: SCNNode) {
        if root.childNode(withName: "htDKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softViseClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softViseClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softViseClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKHStone(on root: SCNNode) {
        if root.childNode(withName: "htDKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softViseClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViseClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViseClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKHBase(on root: SCNNode) {
        if root.childNode(withName: "htDKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViseClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViseClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViseClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
