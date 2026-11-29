import SceneKit
import UIKit

/// Soft HT SoftSoftStemBulrushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftStemBulrushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOggBlooms(on: root)
        addOggStems(on: root)
        addOggLeaves(on: root)
        addOggBees(on: root)
        addOggDew(on: root)
        addOggGrass(on: root)
        addOggButterfly(on: root)
        addOggStone(on: root)
        addOggSoil(on: root)
        addOggCloth(on: root)
        addOggBase(on: root)
        addOggShadow(on: root)
        polishSoftSoftStemBulrushCrestMaterials(on: root)
    }

    private static func addOggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftStemBulrushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOggStems(on root: SCNNode) {
        if root.childNode(withName: "htOggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftStemBulrushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftStemBulrushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOggBees(on root: SCNNode) {
        if root.childNode(withName: "htOggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftStemBulrushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOggDew(on root: SCNNode) {
        if root.childNode(withName: "htOggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftStemBulrushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOggGrass(on root: SCNNode) {
        if root.childNode(withName: "htOggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftStemBulrushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftStemBulrushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOggStone(on root: SCNNode) {
        if root.childNode(withName: "htOggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftStemBulrushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOggSoil(on root: SCNNode) {
        if root.childNode(withName: "htOggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftStemBulrushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOggCloth(on root: SCNNode) {
        if root.childNode(withName: "htOggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftStemBulrushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOggBase(on root: SCNNode) {
        if root.childNode(withName: "htOggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftStemBulrushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOggShadow(on root: SCNNode) {
        if root.childNode(withName: "htOggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOggShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftStemBulrushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftStemBulrushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
