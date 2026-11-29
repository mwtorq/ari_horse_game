import SceneKit
import UIKit

/// Soft HT SoftOscillatingBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOscillatingBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDNBlooms(on: root)
        addDDNStems(on: root)
        addDDNLeaves(on: root)
        addDDNBees(on: root)
        addDDNDew(on: root)
        addDDNGrass(on: root)
        addDDNButterfly(on: root)
        addDDNStone(on: root)
        addDDNSoil(on: root)
        addDDNCloth(on: root)
        addDDNBase(on: root)
        addDDNShadow(on: root)
        polishSoftOscillatingBladeMossCrestMaterials(on: root)
    }

    private static func addDDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOscillatingBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDNStems(on root: SCNNode) {
        if root.childNode(withName: "htDDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOscillatingBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOscillatingBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDNBees(on root: SCNNode) {
        if root.childNode(withName: "htDDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOscillatingBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDNDew(on root: SCNNode) {
        if root.childNode(withName: "htDDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOscillatingBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOscillatingBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOscillatingBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDNStone(on root: SCNNode) {
        if root.childNode(withName: "htDDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOscillatingBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOscillatingBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOscillatingBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDNBase(on root: SCNNode) {
        if root.childNode(withName: "htDDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOscillatingBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOscillatingBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOscillatingBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
