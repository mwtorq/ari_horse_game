import SceneKit
import UIKit

/// Soft HT SoftSmoothPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmoothPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCHBlooms(on: root)
        addDCHStems(on: root)
        addDCHLeaves(on: root)
        addDCHBees(on: root)
        addDCHDew(on: root)
        addDCHGrass(on: root)
        addDCHButterfly(on: root)
        addDCHStone(on: root)
        addDCHSoil(on: root)
        addDCHCloth(on: root)
        addDCHBase(on: root)
        addDCHShadow(on: root)
        polishSoftSmoothPlaneMossCrestMaterials(on: root)
    }

    private static func addDCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmoothPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCHStems(on root: SCNNode) {
        if root.childNode(withName: "htDCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmoothPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmoothPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCHBees(on root: SCNNode) {
        if root.childNode(withName: "htDCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmoothPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCHDew(on root: SCNNode) {
        if root.childNode(withName: "htDCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmoothPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmoothPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmoothPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCHStone(on root: SCNNode) {
        if root.childNode(withName: "htDCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmoothPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSmoothPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSmoothPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCHBase(on root: SCNNode) {
        if root.childNode(withName: "htDCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSmoothPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSmoothPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmoothPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
