import SceneKit
import UIKit

/// Soft HT SoftLanternParadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanternParadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAnfBlooms(on: root)
        addAnfStems(on: root)
        addAnfLeaves(on: root)
        addAnfBees(on: root)
        addAnfDew(on: root)
        addAnfGrass(on: root)
        addAnfButterfly(on: root)
        addAnfStone(on: root)
        addAnfSoil(on: root)
        addAnfCloth(on: root)
        addAnfBase(on: root)
        addAnfShadow(on: root)
        polishSoftLanternParadeMossCrestMaterials(on: root)
    }

    private static func addAnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanternParadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnfStems(on root: SCNNode) {
        if root.childNode(withName: "htAnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanternParadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanternParadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnfBees(on root: SCNNode) {
        if root.childNode(withName: "htAnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanternParadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnfDew(on root: SCNNode) {
        if root.childNode(withName: "htAnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanternParadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanternParadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanternParadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnfStone(on root: SCNNode) {
        if root.childNode(withName: "htAnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanternParadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLanternParadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLanternParadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnfBase(on root: SCNNode) {
        if root.childNode(withName: "htAnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLanternParadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLanternParadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanternParadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
