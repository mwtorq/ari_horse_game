import SceneKit
import UIKit

/// Soft HT SoftPlumbBobMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlumbBobMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZNBlooms(on: root)
        addCZNStems(on: root)
        addCZNLeaves(on: root)
        addCZNBees(on: root)
        addCZNDew(on: root)
        addCZNGrass(on: root)
        addCZNButterfly(on: root)
        addCZNStone(on: root)
        addCZNSoil(on: root)
        addCZNCloth(on: root)
        addCZNBase(on: root)
        addCZNShadow(on: root)
        polishSoftPlumbBobMossCrestMaterials(on: root)
    }

    private static func addCZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlumbBobMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZNStems(on root: SCNNode) {
        if root.childNode(withName: "htCZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlumbBobMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlumbBobMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZNBees(on root: SCNNode) {
        if root.childNode(withName: "htCZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlumbBobMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZNDew(on root: SCNNode) {
        if root.childNode(withName: "htCZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlumbBobMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlumbBobMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlumbBobMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZNStone(on root: SCNNode) {
        if root.childNode(withName: "htCZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlumbBobMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlumbBobMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlumbBobMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZNBase(on root: SCNNode) {
        if root.childNode(withName: "htCZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlumbBobMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlumbBobMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlumbBobMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
