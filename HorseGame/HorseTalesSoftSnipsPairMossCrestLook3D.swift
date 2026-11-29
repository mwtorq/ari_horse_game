import SceneKit
import UIKit

/// Soft HT SoftSnipsPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnipsPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEHBlooms(on: root)
        addCEHStems(on: root)
        addCEHLeaves(on: root)
        addCEHBees(on: root)
        addCEHDew(on: root)
        addCEHGrass(on: root)
        addCEHButterfly(on: root)
        addCEHStone(on: root)
        addCEHSoil(on: root)
        addCEHCloth(on: root)
        addCEHBase(on: root)
        addCEHShadow(on: root)
        polishSoftSnipsPairMossCrestMaterials(on: root)
    }

    private static func addCEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnipsPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEHStems(on root: SCNNode) {
        if root.childNode(withName: "htCEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnipsPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnipsPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEHBees(on root: SCNNode) {
        if root.childNode(withName: "htCEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnipsPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEHDew(on root: SCNNode) {
        if root.childNode(withName: "htCEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnipsPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnipsPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnipsPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEHStone(on root: SCNNode) {
        if root.childNode(withName: "htCEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnipsPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnipsPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnipsPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEHBase(on root: SCNNode) {
        if root.childNode(withName: "htCEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnipsPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnipsPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnipsPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
