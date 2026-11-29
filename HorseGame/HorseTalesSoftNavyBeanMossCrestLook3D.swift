import SceneKit
import UIKit

/// Soft HT SoftNavyBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNavyBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABHBlooms(on: root)
        addABHStems(on: root)
        addABHLeaves(on: root)
        addABHBees(on: root)
        addABHDew(on: root)
        addABHGrass(on: root)
        addABHButterfly(on: root)
        addABHStone(on: root)
        addABHSoil(on: root)
        addABHCloth(on: root)
        addABHBase(on: root)
        addABHShadow(on: root)
        polishSoftNavyBeanMossCrestMaterials(on: root)
    }

    private static func addABHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNavyBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABHStems(on root: SCNNode) {
        if root.childNode(withName: "htABHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNavyBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNavyBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABHBees(on root: SCNNode) {
        if root.childNode(withName: "htABHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNavyBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABHDew(on root: SCNNode) {
        if root.childNode(withName: "htABHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNavyBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABHGrass(on root: SCNNode) {
        if root.childNode(withName: "htABHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNavyBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNavyBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABHStone(on root: SCNNode) {
        if root.childNode(withName: "htABHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNavyBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABHSoil(on root: SCNNode) {
        if root.childNode(withName: "htABHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABHCloth(on root: SCNNode) {
        if root.childNode(withName: "htABHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABHBase(on root: SCNNode) {
        if root.childNode(withName: "htABHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABHShadow(on root: SCNNode) {
        if root.childNode(withName: "htABHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNavyBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
