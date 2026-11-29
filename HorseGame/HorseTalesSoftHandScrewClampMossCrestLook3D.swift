import SceneKit
import UIKit

/// Soft HT SoftHandScrewClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandScrewClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHHBlooms(on: root)
        addEHHStems(on: root)
        addEHHLeaves(on: root)
        addEHHBees(on: root)
        addEHHDew(on: root)
        addEHHGrass(on: root)
        addEHHButterfly(on: root)
        addEHHStone(on: root)
        addEHHSoil(on: root)
        addEHHCloth(on: root)
        addEHHBase(on: root)
        addEHHShadow(on: root)
        polishSoftHandScrewClampMossCrestMaterials(on: root)
    }

    private static func addEHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandScrewClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHHStems(on root: SCNNode) {
        if root.childNode(withName: "htEHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandScrewClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandScrewClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHHBees(on root: SCNNode) {
        if root.childNode(withName: "htEHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandScrewClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHHDew(on root: SCNNode) {
        if root.childNode(withName: "htEHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandScrewClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandScrewClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandScrewClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHHStone(on root: SCNNode) {
        if root.childNode(withName: "htEHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandScrewClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHandScrewClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHandScrewClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHHBase(on root: SCNNode) {
        if root.childNode(withName: "htEHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHandScrewClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHandScrewClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandScrewClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
