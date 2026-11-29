import SceneKit
import UIKit

/// Soft HT SoftGrainVacuumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainVacuumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUNBlooms(on: root)
        addGUNStems(on: root)
        addGUNLeaves(on: root)
        addGUNBees(on: root)
        addGUNDew(on: root)
        addGUNGrass(on: root)
        addGUNButterfly(on: root)
        addGUNStone(on: root)
        addGUNSoil(on: root)
        addGUNCloth(on: root)
        addGUNBase(on: root)
        addGUNShadow(on: root)
        polishSoftGrainVacuumMossCrestMaterials(on: root)
    }

    private static func addGUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainVacuumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUNStems(on root: SCNNode) {
        if root.childNode(withName: "htGUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainVacuumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainVacuumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUNBees(on root: SCNNode) {
        if root.childNode(withName: "htGUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainVacuumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUNDew(on root: SCNNode) {
        if root.childNode(withName: "htGUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainVacuumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainVacuumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainVacuumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUNStone(on root: SCNNode) {
        if root.childNode(withName: "htGUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainVacuumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainVacuumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainVacuumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUNBase(on root: SCNNode) {
        if root.childNode(withName: "htGUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainVacuumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainVacuumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainVacuumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
