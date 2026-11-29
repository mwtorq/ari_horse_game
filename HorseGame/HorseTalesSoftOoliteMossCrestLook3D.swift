import SceneKit
import UIKit

/// Soft HT SoftOoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPslBlooms(on: root)
        addPslStems(on: root)
        addPslLeaves(on: root)
        addPslBees(on: root)
        addPslDew(on: root)
        addPslGrass(on: root)
        addPslButterfly(on: root)
        addPslStone(on: root)
        addPslSoil(on: root)
        addPslCloth(on: root)
        addPslBase(on: root)
        addPslShadow(on: root)
        polishSoftOoliteMossCrestMaterials(on: root)
    }

    private static func addPslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPslStems(on root: SCNNode) {
        if root.childNode(withName: "htPslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPslBees(on root: SCNNode) {
        if root.childNode(withName: "htPslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPslDew(on root: SCNNode) {
        if root.childNode(withName: "htPslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPslGrass(on root: SCNNode) {
        if root.childNode(withName: "htPslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPslStone(on root: SCNNode) {
        if root.childNode(withName: "htPslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPslSoil(on root: SCNNode) {
        if root.childNode(withName: "htPslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPslCloth(on root: SCNNode) {
        if root.childNode(withName: "htPslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPslBase(on root: SCNNode) {
        if root.childNode(withName: "htPslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPslShadow(on root: SCNNode) {
        if root.childNode(withName: "htPslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPslShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
