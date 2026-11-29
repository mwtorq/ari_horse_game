import SceneKit
import UIKit

/// Soft HT SoftCascabelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCascabelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCslBlooms(on: root)
        addCslStems(on: root)
        addCslLeaves(on: root)
        addCslBees(on: root)
        addCslDew(on: root)
        addCslGrass(on: root)
        addCslButterfly(on: root)
        addCslStone(on: root)
        addCslSoil(on: root)
        addCslCloth(on: root)
        addCslBase(on: root)
        addCslShadow(on: root)
        polishSoftCascabelCrestMaterials(on: root)
    }

    private static func addCslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCascabelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCslStems(on root: SCNNode) {
        if root.childNode(withName: "htCslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCascabelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCascabelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCslBees(on root: SCNNode) {
        if root.childNode(withName: "htCslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCascabelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCslDew(on root: SCNNode) {
        if root.childNode(withName: "htCslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCascabelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCslGrass(on root: SCNNode) {
        if root.childNode(withName: "htCslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCascabelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCascabelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCslStone(on root: SCNNode) {
        if root.childNode(withName: "htCslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCascabelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCslSoil(on root: SCNNode) {
        if root.childNode(withName: "htCslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCascabelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCslCloth(on root: SCNNode) {
        if root.childNode(withName: "htCslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCascabelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCslBase(on root: SCNNode) {
        if root.childNode(withName: "htCslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCascabelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCslShadow(on root: SCNNode) {
        if root.childNode(withName: "htCslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCslShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCascabelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCascabelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
