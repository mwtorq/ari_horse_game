import SceneKit
import UIKit

/// Soft HT SoftFarroRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarroRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEHBlooms(on: root)
        addAEHStems(on: root)
        addAEHLeaves(on: root)
        addAEHBees(on: root)
        addAEHDew(on: root)
        addAEHGrass(on: root)
        addAEHButterfly(on: root)
        addAEHStone(on: root)
        addAEHSoil(on: root)
        addAEHCloth(on: root)
        addAEHBase(on: root)
        addAEHShadow(on: root)
        polishSoftFarroRowMossCrestMaterials(on: root)
    }

    private static func addAEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarroRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEHStems(on root: SCNNode) {
        if root.childNode(withName: "htAEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarroRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarroRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEHBees(on root: SCNNode) {
        if root.childNode(withName: "htAEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarroRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEHDew(on root: SCNNode) {
        if root.childNode(withName: "htAEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarroRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarroRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarroRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEHStone(on root: SCNNode) {
        if root.childNode(withName: "htAEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarroRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarroRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarroRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEHBase(on root: SCNNode) {
        if root.childNode(withName: "htAEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarroRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarroRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarroRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
