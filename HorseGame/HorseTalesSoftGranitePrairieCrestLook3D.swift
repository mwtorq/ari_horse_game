import SceneKit
import UIKit

/// Soft HT SoftGranitePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGranitePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGntBlooms(on: root)
        addGntStems(on: root)
        addGntLeaves(on: root)
        addGntBees(on: root)
        addGntDew(on: root)
        addGntGrass(on: root)
        addGntButterfly(on: root)
        addGntStone(on: root)
        addGntSoil(on: root)
        addGntCloth(on: root)
        addGntBase(on: root)
        addGntShadow(on: root)
        polishSoftGranitePrairieCrestMaterials(on: root)
    }

    private static func addGntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGranitePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGntStems(on root: SCNNode) {
        if root.childNode(withName: "htGntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGranitePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGranitePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGntBees(on root: SCNNode) {
        if root.childNode(withName: "htGntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGranitePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGntDew(on root: SCNNode) {
        if root.childNode(withName: "htGntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGranitePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGntGrass(on root: SCNNode) {
        if root.childNode(withName: "htGntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGranitePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGranitePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGntStone(on root: SCNNode) {
        if root.childNode(withName: "htGntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGranitePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGntSoil(on root: SCNNode) {
        if root.childNode(withName: "htGntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGranitePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGntCloth(on root: SCNNode) {
        if root.childNode(withName: "htGntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGranitePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGntBase(on root: SCNNode) {
        if root.childNode(withName: "htGntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGranitePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGntShadow(on root: SCNNode) {
        if root.childNode(withName: "htGntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGntShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGranitePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGranitePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
