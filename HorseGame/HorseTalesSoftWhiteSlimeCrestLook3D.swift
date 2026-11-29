import SceneKit
import UIKit

/// Soft HT SoftWhiteSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYpwBlooms(on: root)
        addYpwStems(on: root)
        addYpwLeaves(on: root)
        addYpwBees(on: root)
        addYpwDew(on: root)
        addYpwGrass(on: root)
        addYpwButterfly(on: root)
        addYpwStone(on: root)
        addYpwSoil(on: root)
        addYpwCloth(on: root)
        addYpwBase(on: root)
        addYpwShadow(on: root)
        polishSoftWhiteSlimeCrestMaterials(on: root)
    }

    private static func addYpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpwStems(on root: SCNNode) {
        if root.childNode(withName: "htYpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYpwBees(on root: SCNNode) {
        if root.childNode(withName: "htYpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpwDew(on root: SCNNode) {
        if root.childNode(withName: "htYpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpwStone(on root: SCNNode) {
        if root.childNode(withName: "htYpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhiteSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhiteSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpwBase(on root: SCNNode) {
        if root.childNode(withName: "htYpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhiteSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhiteSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
