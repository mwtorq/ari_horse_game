import SceneKit
import UIKit

/// Soft HT SoftShovelSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShovelSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLHBlooms(on: root)
        addDLHStems(on: root)
        addDLHLeaves(on: root)
        addDLHBees(on: root)
        addDLHDew(on: root)
        addDLHGrass(on: root)
        addDLHButterfly(on: root)
        addDLHStone(on: root)
        addDLHSoil(on: root)
        addDLHCloth(on: root)
        addDLHBase(on: root)
        addDLHShadow(on: root)
        polishSoftShovelSquareMossCrestMaterials(on: root)
    }

    private static func addDLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShovelSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLHStems(on root: SCNNode) {
        if root.childNode(withName: "htDLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShovelSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShovelSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLHBees(on root: SCNNode) {
        if root.childNode(withName: "htDLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShovelSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLHDew(on root: SCNNode) {
        if root.childNode(withName: "htDLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShovelSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShovelSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShovelSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLHStone(on root: SCNNode) {
        if root.childNode(withName: "htDLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShovelSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShovelSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShovelSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLHBase(on root: SCNNode) {
        if root.childNode(withName: "htDLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShovelSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShovelSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShovelSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
