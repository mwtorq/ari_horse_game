import SceneKit
import UIKit

/// Soft HT SoftMagnolia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagnoliaLook3D {

    static func applyAll(on root: SCNNode) {
        addSmgBlooms(on: root)
        addSmgStems(on: root)
        addSmgLeaves(on: root)
        addSmgBees(on: root)
        addSmgDew(on: root)
        addSmgGrass(on: root)
        addSmgButterfly(on: root)
        addSmgStone(on: root)
        addSmgSoil(on: root)
        addSmgCloth(on: root)
        addSmgBase(on: root)
        addSmgShadow(on: root)
        polishSoftMagnoliaMaterials(on: root)
    }

    private static func addSmgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagnoliaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmgStems(on root: SCNNode) {
        if root.childNode(withName: "htSmgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagnoliaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagnoliaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmgBees(on root: SCNNode) {
        if root.childNode(withName: "htSmgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagnoliaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmgDew(on root: SCNNode) {
        if root.childNode(withName: "htSmgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagnoliaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagnoliaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagnoliaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmgStone(on root: SCNNode) {
        if root.childNode(withName: "htSmgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagnoliaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnoliaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnoliaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmgBase(on root: SCNNode) {
        if root.childNode(withName: "htSmgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnoliaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmgShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnoliaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagnoliaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
