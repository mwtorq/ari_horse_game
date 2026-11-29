import SceneKit
import UIKit

/// Soft HT SoftLoonNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoonNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLNBlooms(on: root)
        addBLNStems(on: root)
        addBLNLeaves(on: root)
        addBLNBees(on: root)
        addBLNDew(on: root)
        addBLNGrass(on: root)
        addBLNButterfly(on: root)
        addBLNStone(on: root)
        addBLNSoil(on: root)
        addBLNCloth(on: root)
        addBLNBase(on: root)
        addBLNShadow(on: root)
        polishSoftLoonNestMossCrestMaterials(on: root)
    }

    private static func addBLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoonNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLNStems(on root: SCNNode) {
        if root.childNode(withName: "htBLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoonNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoonNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLNBees(on root: SCNNode) {
        if root.childNode(withName: "htBLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoonNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLNDew(on root: SCNNode) {
        if root.childNode(withName: "htBLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoonNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoonNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoonNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLNStone(on root: SCNNode) {
        if root.childNode(withName: "htBLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoonNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoonNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoonNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLNBase(on root: SCNNode) {
        if root.childNode(withName: "htBLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoonNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoonNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoonNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
