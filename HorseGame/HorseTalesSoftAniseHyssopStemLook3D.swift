import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopStemLook3D {

    static func applyAll(on root: SCNNode) {
        addAhtBlooms(on: root)
        addAhtStems(on: root)
        addAhtLeaves(on: root)
        addAhtBees(on: root)
        addAhtDew(on: root)
        addAhtGrass(on: root)
        addAhtButterfly(on: root)
        addAhtStone(on: root)
        addAhtSoil(on: root)
        addAhtCloth(on: root)
        addAhtBase(on: root)
        addAhtShadow(on: root)
        polishSoftAniseHyssopStemMaterials(on: root)
    }

    private static func addAhtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhtStems(on root: SCNNode) {
        if root.childNode(withName: "htAhtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhtBees(on root: SCNNode) {
        if root.childNode(withName: "htAhtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhtDew(on root: SCNNode) {
        if root.childNode(withName: "htAhtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhtGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhtStone(on root: SCNNode) {
        if root.childNode(withName: "htAhtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhtSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhtCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhtBase(on root: SCNNode) {
        if root.childNode(withName: "htAhtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhtShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
