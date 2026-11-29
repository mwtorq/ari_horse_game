import SceneKit
import UIKit

/// Soft HT SoftCeramicStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCeramicStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUHBlooms(on: root)
        addCUHStems(on: root)
        addCUHLeaves(on: root)
        addCUHBees(on: root)
        addCUHDew(on: root)
        addCUHGrass(on: root)
        addCUHButterfly(on: root)
        addCUHStone(on: root)
        addCUHSoil(on: root)
        addCUHCloth(on: root)
        addCUHBase(on: root)
        addCUHShadow(on: root)
        polishSoftCeramicStoneMossCrestMaterials(on: root)
    }

    private static func addCUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCeramicStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUHStems(on root: SCNNode) {
        if root.childNode(withName: "htCUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCeramicStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCeramicStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUHBees(on root: SCNNode) {
        if root.childNode(withName: "htCUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCeramicStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUHDew(on root: SCNNode) {
        if root.childNode(withName: "htCUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCeramicStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCeramicStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCeramicStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUHStone(on root: SCNNode) {
        if root.childNode(withName: "htCUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCeramicStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeramicStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeramicStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUHBase(on root: SCNNode) {
        if root.childNode(withName: "htCUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeramicStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCeramicStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCeramicStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
