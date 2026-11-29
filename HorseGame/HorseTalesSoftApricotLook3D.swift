import SceneKit
import UIKit

/// Soft HT SoftApricot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApricotLook3D {

    static func applyAll(on root: SCNNode) {
        addSapBlooms(on: root)
        addSapStems(on: root)
        addSapLeaves(on: root)
        addSapBees(on: root)
        addSapDew(on: root)
        addSapGrass(on: root)
        addSapButterfly(on: root)
        addSapStone(on: root)
        addSapSoil(on: root)
        addSapCloth(on: root)
        addSapBase(on: root)
        addSapShadow(on: root)
        polishSoftApricotMaterials(on: root)
    }

    private static func addSapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softApricotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSapStems(on root: SCNNode) {
        if root.childNode(withName: "htSapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softApricotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softApricotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSapBees(on root: SCNNode) {
        if root.childNode(withName: "htSapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softApricotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSapDew(on root: SCNNode) {
        if root.childNode(withName: "htSapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softApricotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSapGrass(on root: SCNNode) {
        if root.childNode(withName: "htSapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softApricotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softApricotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSapStone(on root: SCNNode) {
        if root.childNode(withName: "htSapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softApricotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSapSoil(on root: SCNNode) {
        if root.childNode(withName: "htSapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApricotSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSapCloth(on root: SCNNode) {
        if root.childNode(withName: "htSapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApricotCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSapBase(on root: SCNNode) {
        if root.childNode(withName: "htSapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApricotBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSapShadow(on root: SCNNode) {
        if root.childNode(withName: "htSapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSapShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApricotShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApricotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
