import SceneKit
import UIKit

/// Soft HT SoftBreedingApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDCBlooms(on: root)
        addGDCStems(on: root)
        addGDCLeaves(on: root)
        addGDCBees(on: root)
        addGDCDew(on: root)
        addGDCGrass(on: root)
        addGDCButterfly(on: root)
        addGDCStone(on: root)
        addGDCSoil(on: root)
        addGDCCloth(on: root)
        addGDCBase(on: root)
        addGDCShadow(on: root)
        polishSoftBreedingApronMossCrestMaterials(on: root)
    }

    private static func addGDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDCStems(on root: SCNNode) {
        if root.childNode(withName: "htGDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDCBees(on root: SCNNode) {
        if root.childNode(withName: "htGDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDCDew(on root: SCNNode) {
        if root.childNode(withName: "htGDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDCStone(on root: SCNNode) {
        if root.childNode(withName: "htGDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreedingApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreedingApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDCBase(on root: SCNNode) {
        if root.childNode(withName: "htGDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreedingApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreedingApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
