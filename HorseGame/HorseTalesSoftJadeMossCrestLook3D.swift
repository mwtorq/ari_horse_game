import SceneKit
import UIKit

/// Soft HT SoftJadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSmyBlooms(on: root)
        addSmyStems(on: root)
        addSmyLeaves(on: root)
        addSmyBees(on: root)
        addSmyDew(on: root)
        addSmyGrass(on: root)
        addSmyButterfly(on: root)
        addSmyStone(on: root)
        addSmySoil(on: root)
        addSmyCloth(on: root)
        addSmyBase(on: root)
        addSmyShadow(on: root)
        polishSoftJadeMossCrestMaterials(on: root)
    }

    private static func addSmyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmyStems(on root: SCNNode) {
        if root.childNode(withName: "htSmyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmyBees(on root: SCNNode) {
        if root.childNode(withName: "htSmyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmyDew(on root: SCNNode) {
        if root.childNode(withName: "htSmyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmyStone(on root: SCNNode) {
        if root.childNode(withName: "htSmyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmySoil(on root: SCNNode) {
        if root.childNode(withName: "htSmySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmyBase(on root: SCNNode) {
        if root.childNode(withName: "htSmyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
