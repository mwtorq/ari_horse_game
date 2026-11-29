import SceneKit
import UIKit

/// Soft HT SoftEarthstarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarthstarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGccBlooms(on: root)
        addGccStems(on: root)
        addGccLeaves(on: root)
        addGccBees(on: root)
        addGccDew(on: root)
        addGccGrass(on: root)
        addGccButterfly(on: root)
        addGccStone(on: root)
        addGccSoil(on: root)
        addGccCloth(on: root)
        addGccBase(on: root)
        addGccShadow(on: root)
        polishSoftEarthstarCrestMaterials(on: root)
    }

    private static func addGccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarthstarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGccStems(on root: SCNNode) {
        if root.childNode(withName: "htGccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarthstarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarthstarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGccBees(on root: SCNNode) {
        if root.childNode(withName: "htGccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarthstarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGccDew(on root: SCNNode) {
        if root.childNode(withName: "htGccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarthstarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGccGrass(on root: SCNNode) {
        if root.childNode(withName: "htGccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarthstarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarthstarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGccStone(on root: SCNNode) {
        if root.childNode(withName: "htGccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarthstarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGccSoil(on root: SCNNode) {
        if root.childNode(withName: "htGccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarthstarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGccCloth(on root: SCNNode) {
        if root.childNode(withName: "htGccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarthstarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGccBase(on root: SCNNode) {
        if root.childNode(withName: "htGccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarthstarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGccShadow(on root: SCNNode) {
        if root.childNode(withName: "htGccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGccShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEarthstarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarthstarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
