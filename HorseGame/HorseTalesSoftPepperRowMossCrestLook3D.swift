import SceneKit
import UIKit

/// Soft HT SoftPepperRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJHBlooms(on: root)
        addAJHStems(on: root)
        addAJHLeaves(on: root)
        addAJHBees(on: root)
        addAJHDew(on: root)
        addAJHGrass(on: root)
        addAJHButterfly(on: root)
        addAJHStone(on: root)
        addAJHSoil(on: root)
        addAJHCloth(on: root)
        addAJHBase(on: root)
        addAJHShadow(on: root)
        polishSoftPepperRowMossCrestMaterials(on: root)
    }

    private static func addAJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJHStems(on root: SCNNode) {
        if root.childNode(withName: "htAJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJHBees(on root: SCNNode) {
        if root.childNode(withName: "htAJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJHDew(on root: SCNNode) {
        if root.childNode(withName: "htAJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJHStone(on root: SCNNode) {
        if root.childNode(withName: "htAJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPepperRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPepperRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJHBase(on root: SCNNode) {
        if root.childNode(withName: "htAJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPepperRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPepperRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
