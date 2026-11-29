import SceneKit
import UIKit

/// Soft HT SoftHoldingPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoldingPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAHBlooms(on: root)
        addBAHStems(on: root)
        addBAHLeaves(on: root)
        addBAHBees(on: root)
        addBAHDew(on: root)
        addBAHGrass(on: root)
        addBAHButterfly(on: root)
        addBAHStone(on: root)
        addBAHSoil(on: root)
        addBAHCloth(on: root)
        addBAHBase(on: root)
        addBAHShadow(on: root)
        polishSoftHoldingPenMossCrestMaterials(on: root)
    }

    private static func addBAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoldingPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAHStems(on root: SCNNode) {
        if root.childNode(withName: "htBAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoldingPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoldingPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAHBees(on root: SCNNode) {
        if root.childNode(withName: "htBAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoldingPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAHDew(on root: SCNNode) {
        if root.childNode(withName: "htBAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoldingPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoldingPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoldingPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAHStone(on root: SCNNode) {
        if root.childNode(withName: "htBAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoldingPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoldingPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoldingPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAHBase(on root: SCNNode) {
        if root.childNode(withName: "htBAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoldingPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoldingPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoldingPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
