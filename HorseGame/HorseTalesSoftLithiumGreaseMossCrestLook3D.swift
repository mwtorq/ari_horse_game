import SceneKit
import UIKit

/// Soft HT SoftLithiumGreaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLithiumGreaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSYBlooms(on: root)
        addCSYStems(on: root)
        addCSYLeaves(on: root)
        addCSYBees(on: root)
        addCSYDew(on: root)
        addCSYGrass(on: root)
        addCSYButterfly(on: root)
        addCSYStone(on: root)
        addCSYSoil(on: root)
        addCSYCloth(on: root)
        addCSYBase(on: root)
        addCSYShadow(on: root)
        polishSoftLithiumGreaseMossCrestMaterials(on: root)
    }

    private static func addCSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLithiumGreaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSYStems(on root: SCNNode) {
        if root.childNode(withName: "htCSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLithiumGreaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLithiumGreaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSYBees(on root: SCNNode) {
        if root.childNode(withName: "htCSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLithiumGreaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSYDew(on root: SCNNode) {
        if root.childNode(withName: "htCSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLithiumGreaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLithiumGreaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLithiumGreaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSYStone(on root: SCNNode) {
        if root.childNode(withName: "htCSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLithiumGreaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLithiumGreaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLithiumGreaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSYBase(on root: SCNNode) {
        if root.childNode(withName: "htCSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLithiumGreaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLithiumGreaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLithiumGreaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
