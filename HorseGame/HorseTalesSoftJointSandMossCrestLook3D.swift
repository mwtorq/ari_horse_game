import SceneKit
import UIKit

/// Soft HT SoftJointSandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJointSandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOHBlooms(on: root)
        addDOHStems(on: root)
        addDOHLeaves(on: root)
        addDOHBees(on: root)
        addDOHDew(on: root)
        addDOHGrass(on: root)
        addDOHButterfly(on: root)
        addDOHStone(on: root)
        addDOHSoil(on: root)
        addDOHCloth(on: root)
        addDOHBase(on: root)
        addDOHShadow(on: root)
        polishSoftJointSandMossCrestMaterials(on: root)
    }

    private static func addDOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJointSandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOHStems(on root: SCNNode) {
        if root.childNode(withName: "htDOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJointSandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJointSandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOHBees(on root: SCNNode) {
        if root.childNode(withName: "htDOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJointSandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOHDew(on root: SCNNode) {
        if root.childNode(withName: "htDOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJointSandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJointSandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJointSandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOHStone(on root: SCNNode) {
        if root.childNode(withName: "htDOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJointSandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointSandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointSandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOHBase(on root: SCNNode) {
        if root.childNode(withName: "htDOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointSandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJointSandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJointSandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
