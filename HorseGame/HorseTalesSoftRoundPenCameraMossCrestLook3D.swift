import SceneKit
import UIKit

/// Soft HT SoftRoundPenCameraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenCameraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCHBlooms(on: root)
        addHCHStems(on: root)
        addHCHLeaves(on: root)
        addHCHBees(on: root)
        addHCHDew(on: root)
        addHCHGrass(on: root)
        addHCHButterfly(on: root)
        addHCHStone(on: root)
        addHCHSoil(on: root)
        addHCHCloth(on: root)
        addHCHBase(on: root)
        addHCHShadow(on: root)
        polishSoftRoundPenCameraMossCrestMaterials(on: root)
    }

    private static func addHCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenCameraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCHStems(on root: SCNNode) {
        if root.childNode(withName: "htHCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenCameraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenCameraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCHBees(on root: SCNNode) {
        if root.childNode(withName: "htHCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenCameraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCHDew(on root: SCNNode) {
        if root.childNode(withName: "htHCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenCameraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenCameraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenCameraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCHStone(on root: SCNNode) {
        if root.childNode(withName: "htHCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenCameraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCameraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCameraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCHBase(on root: SCNNode) {
        if root.childNode(withName: "htHCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCameraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCameraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenCameraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
