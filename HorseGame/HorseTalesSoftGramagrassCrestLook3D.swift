import SceneKit
import UIKit

/// Soft HT SoftGramagrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGramagrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmgBlooms(on: root)
        addGmgStems(on: root)
        addGmgLeaves(on: root)
        addGmgBees(on: root)
        addGmgDew(on: root)
        addGmgGrass(on: root)
        addGmgButterfly(on: root)
        addGmgStone(on: root)
        addGmgSoil(on: root)
        addGmgCloth(on: root)
        addGmgBase(on: root)
        addGmgShadow(on: root)
        polishSoftGramagrassCrestMaterials(on: root)
    }

    private static func addGmgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGramagrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmgStems(on root: SCNNode) {
        if root.childNode(withName: "htGmgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGramagrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGramagrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmgBees(on root: SCNNode) {
        if root.childNode(withName: "htGmgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGramagrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmgDew(on root: SCNNode) {
        if root.childNode(withName: "htGmgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGramagrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmgGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGramagrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGramagrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmgStone(on root: SCNNode) {
        if root.childNode(withName: "htGmgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGramagrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmgSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmgCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmgBase(on root: SCNNode) {
        if root.childNode(withName: "htGmgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmgShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGramagrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
