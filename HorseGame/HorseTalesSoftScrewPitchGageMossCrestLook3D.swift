import SceneKit
import UIKit

/// Soft HT SoftScrewPitchGageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrewPitchGageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGHBlooms(on: root)
        addEGHStems(on: root)
        addEGHLeaves(on: root)
        addEGHBees(on: root)
        addEGHDew(on: root)
        addEGHGrass(on: root)
        addEGHButterfly(on: root)
        addEGHStone(on: root)
        addEGHSoil(on: root)
        addEGHCloth(on: root)
        addEGHBase(on: root)
        addEGHShadow(on: root)
        polishSoftScrewPitchGageMossCrestMaterials(on: root)
    }

    private static func addEGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrewPitchGageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGHStems(on root: SCNNode) {
        if root.childNode(withName: "htEGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrewPitchGageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrewPitchGageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGHBees(on root: SCNNode) {
        if root.childNode(withName: "htEGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrewPitchGageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGHDew(on root: SCNNode) {
        if root.childNode(withName: "htEGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrewPitchGageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrewPitchGageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrewPitchGageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGHStone(on root: SCNNode) {
        if root.childNode(withName: "htEGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrewPitchGageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrewPitchGageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrewPitchGageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGHBase(on root: SCNNode) {
        if root.childNode(withName: "htEGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrewPitchGageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrewPitchGageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrewPitchGageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
