import SceneKit
import UIKit

/// Soft HT SoftGrainHopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainHopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVBBlooms(on: root)
        addGVBStems(on: root)
        addGVBLeaves(on: root)
        addGVBBees(on: root)
        addGVBDew(on: root)
        addGVBGrass(on: root)
        addGVBButterfly(on: root)
        addGVBStone(on: root)
        addGVBSoil(on: root)
        addGVBCloth(on: root)
        addGVBBase(on: root)
        addGVBShadow(on: root)
        polishSoftGrainHopperMossCrestMaterials(on: root)
    }

    private static func addGVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainHopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVBStems(on root: SCNNode) {
        if root.childNode(withName: "htGVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainHopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainHopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVBBees(on root: SCNNode) {
        if root.childNode(withName: "htGVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainHopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVBDew(on root: SCNNode) {
        if root.childNode(withName: "htGVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainHopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainHopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainHopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVBStone(on root: SCNNode) {
        if root.childNode(withName: "htGVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainHopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainHopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainHopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVBBase(on root: SCNNode) {
        if root.childNode(withName: "htGVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainHopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainHopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainHopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
