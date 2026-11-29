import SceneKit
import UIKit

/// Soft HT SoftCarolinaGoldRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarolinaGoldRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFHBlooms(on: root)
        addAFHStems(on: root)
        addAFHLeaves(on: root)
        addAFHBees(on: root)
        addAFHDew(on: root)
        addAFHGrass(on: root)
        addAFHButterfly(on: root)
        addAFHStone(on: root)
        addAFHSoil(on: root)
        addAFHCloth(on: root)
        addAFHBase(on: root)
        addAFHShadow(on: root)
        polishSoftCarolinaGoldRowMossCrestMaterials(on: root)
    }

    private static func addAFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarolinaGoldRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFHStems(on root: SCNNode) {
        if root.childNode(withName: "htAFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarolinaGoldRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarolinaGoldRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFHBees(on root: SCNNode) {
        if root.childNode(withName: "htAFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarolinaGoldRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFHDew(on root: SCNNode) {
        if root.childNode(withName: "htAFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarolinaGoldRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarolinaGoldRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarolinaGoldRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFHStone(on root: SCNNode) {
        if root.childNode(withName: "htAFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarolinaGoldRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarolinaGoldRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarolinaGoldRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFHBase(on root: SCNNode) {
        if root.childNode(withName: "htAFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarolinaGoldRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarolinaGoldRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarolinaGoldRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
