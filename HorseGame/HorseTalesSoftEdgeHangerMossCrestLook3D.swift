import SceneKit
import UIKit

/// Soft HT SoftEdgeHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKHBlooms(on: root)
        addKKHStems(on: root)
        addKKHLeaves(on: root)
        addKKHBees(on: root)
        addKKHDew(on: root)
        addKKHGrass(on: root)
        addKKHButterfly(on: root)
        addKKHStone(on: root)
        addKKHSoil(on: root)
        addKKHCloth(on: root)
        addKKHBase(on: root)
        addKKHShadow(on: root)
        polishSoftEdgeHangerMossCrestMaterials(on: root)
    }

    private static func addKKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKHStems(on root: SCNNode) {
        if root.childNode(withName: "htKKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKHBees(on root: SCNNode) {
        if root.childNode(withName: "htKKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKHDew(on root: SCNNode) {
        if root.childNode(withName: "htKKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKHStone(on root: SCNNode) {
        if root.childNode(withName: "htKKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKHBase(on root: SCNNode) {
        if root.childNode(withName: "htKKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
