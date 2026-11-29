import SceneKit
import UIKit

/// Soft HT SoftGalangalCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGalangalCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGlhBlooms(on: root)
        addGlhStems(on: root)
        addGlhLeaves(on: root)
        addGlhBees(on: root)
        addGlhDew(on: root)
        addGlhGrass(on: root)
        addGlhButterfly(on: root)
        addGlhStone(on: root)
        addGlhSoil(on: root)
        addGlhCloth(on: root)
        addGlhBase(on: root)
        addGlhShadow(on: root)
        polishSoftGalangalCrestMaterials(on: root)
    }

    private static func addGlhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGalangalCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlhStems(on root: SCNNode) {
        if root.childNode(withName: "htGlhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGalangalCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGalangalCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlhBees(on root: SCNNode) {
        if root.childNode(withName: "htGlhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGalangalCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlhDew(on root: SCNNode) {
        if root.childNode(withName: "htGlhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGalangalCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlhGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGalangalCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGalangalCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlhStone(on root: SCNNode) {
        if root.childNode(withName: "htGlhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGalangalCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlhSoil(on root: SCNNode) {
        if root.childNode(withName: "htGlhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGalangalCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlhCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGalangalCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlhBase(on root: SCNNode) {
        if root.childNode(withName: "htGlhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGalangalCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlhShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlhShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGalangalCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGalangalCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
