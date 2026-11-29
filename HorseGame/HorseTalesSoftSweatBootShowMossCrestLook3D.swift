import SceneKit
import UIKit

/// Soft HT SoftSweatBootShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatBootShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAEBlooms(on: root)
        addGAEStems(on: root)
        addGAELeaves(on: root)
        addGAEBees(on: root)
        addGAEDew(on: root)
        addGAEGrass(on: root)
        addGAEButterfly(on: root)
        addGAEStone(on: root)
        addGAESoil(on: root)
        addGAECloth(on: root)
        addGAEBase(on: root)
        addGAEShadow(on: root)
        polishSoftSweatBootShowMossCrestMaterials(on: root)
    }

    private static func addGAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatBootShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAEStems(on root: SCNNode) {
        if root.childNode(withName: "htGAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatBootShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatBootShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAEBees(on root: SCNNode) {
        if root.childNode(withName: "htGAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatBootShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAEDew(on root: SCNNode) {
        if root.childNode(withName: "htGAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatBootShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatBootShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatBootShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAEStone(on root: SCNNode) {
        if root.childNode(withName: "htGAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatBootShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAESoil(on root: SCNNode) {
        if root.childNode(withName: "htGAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatBootShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAECloth(on root: SCNNode) {
        if root.childNode(withName: "htGAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatBootShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAEBase(on root: SCNNode) {
        if root.childNode(withName: "htGAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatBootShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatBootShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatBootShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
