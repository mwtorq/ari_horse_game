import SceneKit
import UIKit

/// Soft HT SoftReinSideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUHBlooms(on: root)
        addHUHStems(on: root)
        addHUHLeaves(on: root)
        addHUHBees(on: root)
        addHUHDew(on: root)
        addHUHGrass(on: root)
        addHUHButterfly(on: root)
        addHUHStone(on: root)
        addHUHSoil(on: root)
        addHUHCloth(on: root)
        addHUHBase(on: root)
        addHUHShadow(on: root)
        polishSoftReinSideMossCrestMaterials(on: root)
    }

    private static func addHUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUHStems(on root: SCNNode) {
        if root.childNode(withName: "htHUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUHBees(on root: SCNNode) {
        if root.childNode(withName: "htHUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUHDew(on root: SCNNode) {
        if root.childNode(withName: "htHUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUHStone(on root: SCNNode) {
        if root.childNode(withName: "htHUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinSideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinSideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUHBase(on root: SCNNode) {
        if root.childNode(withName: "htHUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinSideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinSideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
