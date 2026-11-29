import SceneKit
import UIKit

/// Soft HT SoftPinkSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinkSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZpwBlooms(on: root)
        addZpwStems(on: root)
        addZpwLeaves(on: root)
        addZpwBees(on: root)
        addZpwDew(on: root)
        addZpwGrass(on: root)
        addZpwButterfly(on: root)
        addZpwStone(on: root)
        addZpwSoil(on: root)
        addZpwCloth(on: root)
        addZpwBase(on: root)
        addZpwShadow(on: root)
        polishSoftPinkSlimeCrestMaterials(on: root)
    }

    private static func addZpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinkSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpwStems(on root: SCNNode) {
        if root.childNode(withName: "htZpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinkSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinkSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZpwBees(on root: SCNNode) {
        if root.childNode(withName: "htZpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinkSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpwDew(on root: SCNNode) {
        if root.childNode(withName: "htZpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinkSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinkSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinkSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpwStone(on root: SCNNode) {
        if root.childNode(withName: "htZpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinkSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPinkSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPinkSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpwBase(on root: SCNNode) {
        if root.childNode(withName: "htZpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPinkSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPinkSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinkSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
