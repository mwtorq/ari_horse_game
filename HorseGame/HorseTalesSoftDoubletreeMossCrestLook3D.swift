import SceneKit
import UIKit

/// Soft HT SoftDoubletreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoubletreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXNBlooms(on: root)
        addBXNStems(on: root)
        addBXNLeaves(on: root)
        addBXNBees(on: root)
        addBXNDew(on: root)
        addBXNGrass(on: root)
        addBXNButterfly(on: root)
        addBXNStone(on: root)
        addBXNSoil(on: root)
        addBXNCloth(on: root)
        addBXNBase(on: root)
        addBXNShadow(on: root)
        polishSoftDoubletreeMossCrestMaterials(on: root)
    }

    private static func addBXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoubletreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXNStems(on root: SCNNode) {
        if root.childNode(withName: "htBXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoubletreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoubletreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXNBees(on root: SCNNode) {
        if root.childNode(withName: "htBXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoubletreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXNDew(on root: SCNNode) {
        if root.childNode(withName: "htBXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoubletreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoubletreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoubletreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXNStone(on root: SCNNode) {
        if root.childNode(withName: "htBXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoubletreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubletreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubletreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXNBase(on root: SCNNode) {
        if root.childNode(withName: "htBXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubletreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubletreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoubletreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
