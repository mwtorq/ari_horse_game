import SceneKit
import UIKit

/// Soft HT SoftGrainLegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainLegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVCBlooms(on: root)
        addGVCStems(on: root)
        addGVCLeaves(on: root)
        addGVCBees(on: root)
        addGVCDew(on: root)
        addGVCGrass(on: root)
        addGVCButterfly(on: root)
        addGVCStone(on: root)
        addGVCSoil(on: root)
        addGVCCloth(on: root)
        addGVCBase(on: root)
        addGVCShadow(on: root)
        polishSoftGrainLegMossCrestMaterials(on: root)
    }

    private static func addGVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainLegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVCStems(on root: SCNNode) {
        if root.childNode(withName: "htGVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainLegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainLegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVCBees(on root: SCNNode) {
        if root.childNode(withName: "htGVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainLegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVCDew(on root: SCNNode) {
        if root.childNode(withName: "htGVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainLegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainLegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainLegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVCStone(on root: SCNNode) {
        if root.childNode(withName: "htGVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainLegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVCBase(on root: SCNNode) {
        if root.childNode(withName: "htGVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainLegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
