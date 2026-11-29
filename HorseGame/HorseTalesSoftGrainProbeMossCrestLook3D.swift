import SceneKit
import UIKit

/// Soft HT SoftGrainProbeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainProbeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUHBlooms(on: root)
        addGUHStems(on: root)
        addGUHLeaves(on: root)
        addGUHBees(on: root)
        addGUHDew(on: root)
        addGUHGrass(on: root)
        addGUHButterfly(on: root)
        addGUHStone(on: root)
        addGUHSoil(on: root)
        addGUHCloth(on: root)
        addGUHBase(on: root)
        addGUHShadow(on: root)
        polishSoftGrainProbeMossCrestMaterials(on: root)
    }

    private static func addGUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainProbeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUHStems(on root: SCNNode) {
        if root.childNode(withName: "htGUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainProbeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainProbeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUHBees(on root: SCNNode) {
        if root.childNode(withName: "htGUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainProbeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUHDew(on root: SCNNode) {
        if root.childNode(withName: "htGUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainProbeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainProbeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainProbeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUHStone(on root: SCNNode) {
        if root.childNode(withName: "htGUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainProbeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainProbeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainProbeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUHBase(on root: SCNNode) {
        if root.childNode(withName: "htGUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainProbeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainProbeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainProbeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
