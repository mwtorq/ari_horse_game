import SceneKit
import UIKit

/// Soft HT SoftGreatLobeliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreatLobeliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGlcBlooms(on: root)
        addGlcStems(on: root)
        addGlcLeaves(on: root)
        addGlcBees(on: root)
        addGlcDew(on: root)
        addGlcGrass(on: root)
        addGlcButterfly(on: root)
        addGlcStone(on: root)
        addGlcSoil(on: root)
        addGlcCloth(on: root)
        addGlcBase(on: root)
        addGlcShadow(on: root)
        polishSoftGreatLobeliaCrestMaterials(on: root)
    }

    private static func addGlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreatLobeliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlcStems(on root: SCNNode) {
        if root.childNode(withName: "htGlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreatLobeliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreatLobeliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlcBees(on root: SCNNode) {
        if root.childNode(withName: "htGlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreatLobeliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlcDew(on root: SCNNode) {
        if root.childNode(withName: "htGlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreatLobeliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreatLobeliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreatLobeliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlcStone(on root: SCNNode) {
        if root.childNode(withName: "htGlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreatLobeliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htGlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreatLobeliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreatLobeliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlcBase(on root: SCNNode) {
        if root.childNode(withName: "htGlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreatLobeliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreatLobeliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreatLobeliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
