import SceneKit
import UIKit

/// Soft HT SoftManureGrappleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureGrappleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYQBlooms(on: root)
        addGYQStems(on: root)
        addGYQLeaves(on: root)
        addGYQBees(on: root)
        addGYQDew(on: root)
        addGYQGrass(on: root)
        addGYQButterfly(on: root)
        addGYQStone(on: root)
        addGYQSoil(on: root)
        addGYQCloth(on: root)
        addGYQBase(on: root)
        addGYQShadow(on: root)
        polishSoftManureGrappleMossCrestMaterials(on: root)
    }

    private static func addGYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureGrappleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYQStems(on root: SCNNode) {
        if root.childNode(withName: "htGYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureGrappleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureGrappleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYQBees(on root: SCNNode) {
        if root.childNode(withName: "htGYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureGrappleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYQDew(on root: SCNNode) {
        if root.childNode(withName: "htGYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureGrappleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureGrappleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureGrappleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYQStone(on root: SCNNode) {
        if root.childNode(withName: "htGYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureGrappleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureGrappleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureGrappleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYQBase(on root: SCNNode) {
        if root.childNode(withName: "htGYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureGrappleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureGrappleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureGrappleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
