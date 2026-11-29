import SceneKit
import UIKit

/// Soft HT SoftGalangal accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGalangalLook3D {

    static func applyAll(on root: SCNNode) {
        addGlgBlooms(on: root)
        addGlgStems(on: root)
        addGlgLeaves(on: root)
        addGlgBees(on: root)
        addGlgDew(on: root)
        addGlgGrass(on: root)
        addGlgButterfly(on: root)
        addGlgStone(on: root)
        addGlgSoil(on: root)
        addGlgCloth(on: root)
        addGlgBase(on: root)
        addGlgShadow(on: root)
        polishSoftGalangalMaterials(on: root)
    }

    private static func addGlgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGalangalBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlgStems(on root: SCNNode) {
        if root.childNode(withName: "htGlgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGalangalStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGalangalLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlgBees(on root: SCNNode) {
        if root.childNode(withName: "htGlgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGalangalBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlgDew(on root: SCNNode) {
        if root.childNode(withName: "htGlgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGalangalDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlgGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGalangalGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGalangalButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlgStone(on root: SCNNode) {
        if root.childNode(withName: "htGlgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGalangalStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlgSoil(on root: SCNNode) {
        if root.childNode(withName: "htGlgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGalangalSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlgCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGalangalCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlgBase(on root: SCNNode) {
        if root.childNode(withName: "htGlgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGalangalBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlgShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGalangalShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGalangalMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
