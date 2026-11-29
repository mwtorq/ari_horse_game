import SceneKit
import UIKit

/// Soft HT SoftPartridgePeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPartridgePeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJkwBlooms(on: root)
        addJkwStems(on: root)
        addJkwLeaves(on: root)
        addJkwBees(on: root)
        addJkwDew(on: root)
        addJkwGrass(on: root)
        addJkwButterfly(on: root)
        addJkwStone(on: root)
        addJkwSoil(on: root)
        addJkwCloth(on: root)
        addJkwBase(on: root)
        addJkwShadow(on: root)
        polishSoftPartridgePeaMossCrestMaterials(on: root)
    }

    private static func addJkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPartridgePeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkwStems(on root: SCNNode) {
        if root.childNode(withName: "htJkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPartridgePeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPartridgePeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJkwBees(on root: SCNNode) {
        if root.childNode(withName: "htJkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPartridgePeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkwDew(on root: SCNNode) {
        if root.childNode(withName: "htJkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPartridgePeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPartridgePeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPartridgePeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkwStone(on root: SCNNode) {
        if root.childNode(withName: "htJkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPartridgePeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkwBase(on root: SCNNode) {
        if root.childNode(withName: "htJkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPartridgePeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPartridgePeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
