import SceneKit
import UIKit

/// Soft HT SoftFoalingCameraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingCameraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCHBlooms(on: root)
        addGCHStems(on: root)
        addGCHLeaves(on: root)
        addGCHBees(on: root)
        addGCHDew(on: root)
        addGCHGrass(on: root)
        addGCHButterfly(on: root)
        addGCHStone(on: root)
        addGCHSoil(on: root)
        addGCHCloth(on: root)
        addGCHBase(on: root)
        addGCHShadow(on: root)
        polishSoftFoalingCameraMossCrestMaterials(on: root)
    }

    private static func addGCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingCameraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCHStems(on root: SCNNode) {
        if root.childNode(withName: "htGCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingCameraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingCameraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCHBees(on root: SCNNode) {
        if root.childNode(withName: "htGCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingCameraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCHDew(on root: SCNNode) {
        if root.childNode(withName: "htGCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingCameraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingCameraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingCameraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCHStone(on root: SCNNode) {
        if root.childNode(withName: "htGCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingCameraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFoalingCameraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFoalingCameraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCHBase(on root: SCNNode) {
        if root.childNode(withName: "htGCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFoalingCameraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFoalingCameraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingCameraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
