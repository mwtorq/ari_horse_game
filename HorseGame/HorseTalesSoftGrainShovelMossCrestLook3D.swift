import SceneKit
import UIKit

/// Soft HT SoftGrainShovelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainShovelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLNBlooms(on: root)
        addDLNStems(on: root)
        addDLNLeaves(on: root)
        addDLNBees(on: root)
        addDLNDew(on: root)
        addDLNGrass(on: root)
        addDLNButterfly(on: root)
        addDLNStone(on: root)
        addDLNSoil(on: root)
        addDLNCloth(on: root)
        addDLNBase(on: root)
        addDLNShadow(on: root)
        polishSoftGrainShovelMossCrestMaterials(on: root)
    }

    private static func addDLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainShovelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLNStems(on root: SCNNode) {
        if root.childNode(withName: "htDLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainShovelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainShovelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLNBees(on root: SCNNode) {
        if root.childNode(withName: "htDLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainShovelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLNDew(on root: SCNNode) {
        if root.childNode(withName: "htDLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainShovelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainShovelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainShovelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLNStone(on root: SCNNode) {
        if root.childNode(withName: "htDLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainShovelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainShovelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainShovelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLNBase(on root: SCNNode) {
        if root.childNode(withName: "htDLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainShovelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainShovelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainShovelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
