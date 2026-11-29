import SceneKit
import UIKit

/// Soft HT SoftStableGFCIMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableGFCIMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSHBlooms(on: root)
        addGSHStems(on: root)
        addGSHLeaves(on: root)
        addGSHBees(on: root)
        addGSHDew(on: root)
        addGSHGrass(on: root)
        addGSHButterfly(on: root)
        addGSHStone(on: root)
        addGSHSoil(on: root)
        addGSHCloth(on: root)
        addGSHBase(on: root)
        addGSHShadow(on: root)
        polishSoftStableGFCIMossCrestMaterials(on: root)
    }

    private static func addGSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableGFCIMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSHStems(on root: SCNNode) {
        if root.childNode(withName: "htGSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableGFCIMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableGFCIMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSHBees(on root: SCNNode) {
        if root.childNode(withName: "htGSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableGFCIMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSHDew(on root: SCNNode) {
        if root.childNode(withName: "htGSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableGFCIMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableGFCIMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableGFCIMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSHStone(on root: SCNNode) {
        if root.childNode(withName: "htGSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableGFCIMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableGFCIMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableGFCIMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSHBase(on root: SCNNode) {
        if root.childNode(withName: "htGSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableGFCIMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableGFCIMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableGFCIMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
