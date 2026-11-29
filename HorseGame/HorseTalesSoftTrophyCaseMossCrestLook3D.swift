import SceneKit
import UIKit

/// Soft HT SoftTrophyCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATGBlooms(on: root)
        addATGStems(on: root)
        addATGLeaves(on: root)
        addATGBees(on: root)
        addATGDew(on: root)
        addATGGrass(on: root)
        addATGButterfly(on: root)
        addATGStone(on: root)
        addATGSoil(on: root)
        addATGCloth(on: root)
        addATGBase(on: root)
        addATGShadow(on: root)
        polishSoftTrophyCaseMossCrestMaterials(on: root)
    }

    private static func addATGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATGStems(on root: SCNNode) {
        if root.childNode(withName: "htATGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATGBees(on root: SCNNode) {
        if root.childNode(withName: "htATGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATGDew(on root: SCNNode) {
        if root.childNode(withName: "htATGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATGGrass(on root: SCNNode) {
        if root.childNode(withName: "htATGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATGStone(on root: SCNNode) {
        if root.childNode(withName: "htATGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATGSoil(on root: SCNNode) {
        if root.childNode(withName: "htATGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATGCloth(on root: SCNNode) {
        if root.childNode(withName: "htATGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATGBase(on root: SCNNode) {
        if root.childNode(withName: "htATGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATGShadow(on root: SCNNode) {
        if root.childNode(withName: "htATGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
