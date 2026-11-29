import SceneKit
import UIKit

/// Soft HT SoftGrainCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGURBlooms(on: root)
        addGURStems(on: root)
        addGURLeaves(on: root)
        addGURBees(on: root)
        addGURDew(on: root)
        addGURGrass(on: root)
        addGURButterfly(on: root)
        addGURStone(on: root)
        addGURSoil(on: root)
        addGURCloth(on: root)
        addGURBase(on: root)
        addGURShadow(on: root)
        polishSoftGrainCoverMossCrestMaterials(on: root)
    }

    private static func addGURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGURStems(on root: SCNNode) {
        if root.childNode(withName: "htGURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGURBees(on root: SCNNode) {
        if root.childNode(withName: "htGURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGURDew(on root: SCNNode) {
        if root.childNode(withName: "htGURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGURGrass(on root: SCNNode) {
        if root.childNode(withName: "htGURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGURStone(on root: SCNNode) {
        if root.childNode(withName: "htGURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGURSoil(on root: SCNNode) {
        if root.childNode(withName: "htGURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGURCloth(on root: SCNNode) {
        if root.childNode(withName: "htGURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGURBase(on root: SCNNode) {
        if root.childNode(withName: "htGURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGURShadow(on root: SCNNode) {
        if root.childNode(withName: "htGURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGURShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGrainCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
