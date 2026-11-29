import SceneKit
import UIKit

/// Soft HT SoftRimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGamBlooms(on: root)
        addGamStems(on: root)
        addGamLeaves(on: root)
        addGamBees(on: root)
        addGamDew(on: root)
        addGamGrass(on: root)
        addGamButterfly(on: root)
        addGamStone(on: root)
        addGamSoil(on: root)
        addGamCloth(on: root)
        addGamBase(on: root)
        addGamShadow(on: root)
        polishSoftRimeMossCrestMaterials(on: root)
    }

    private static func addGamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGamStems(on root: SCNNode) {
        if root.childNode(withName: "htGamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGamBees(on root: SCNNode) {
        if root.childNode(withName: "htGamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGamDew(on root: SCNNode) {
        if root.childNode(withName: "htGamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGamGrass(on root: SCNNode) {
        if root.childNode(withName: "htGamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGamStone(on root: SCNNode) {
        if root.childNode(withName: "htGamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGamSoil(on root: SCNNode) {
        if root.childNode(withName: "htGamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGamCloth(on root: SCNNode) {
        if root.childNode(withName: "htGamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGamBase(on root: SCNNode) {
        if root.childNode(withName: "htGamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGamShadow(on root: SCNNode) {
        if root.childNode(withName: "htGamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGamShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
