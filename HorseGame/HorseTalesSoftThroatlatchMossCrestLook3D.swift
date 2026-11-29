import SceneKit
import UIKit

/// Soft HT SoftThroatlatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThroatlatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWHBlooms(on: root)
        addAWHStems(on: root)
        addAWHLeaves(on: root)
        addAWHBees(on: root)
        addAWHDew(on: root)
        addAWHGrass(on: root)
        addAWHButterfly(on: root)
        addAWHStone(on: root)
        addAWHSoil(on: root)
        addAWHCloth(on: root)
        addAWHBase(on: root)
        addAWHShadow(on: root)
        polishSoftThroatlatchMossCrestMaterials(on: root)
    }

    private static func addAWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThroatlatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWHStems(on root: SCNNode) {
        if root.childNode(withName: "htAWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThroatlatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThroatlatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWHBees(on root: SCNNode) {
        if root.childNode(withName: "htAWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThroatlatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWHDew(on root: SCNNode) {
        if root.childNode(withName: "htAWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThroatlatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThroatlatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThroatlatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWHStone(on root: SCNNode) {
        if root.childNode(withName: "htAWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThroatlatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWHBase(on root: SCNNode) {
        if root.childNode(withName: "htAWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThroatlatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
