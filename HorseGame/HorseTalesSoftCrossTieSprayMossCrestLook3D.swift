import SceneKit
import UIKit

/// Soft HT SoftCrossTieSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDNBlooms(on: root)
        addHDNStems(on: root)
        addHDNLeaves(on: root)
        addHDNBees(on: root)
        addHDNDew(on: root)
        addHDNGrass(on: root)
        addHDNButterfly(on: root)
        addHDNStone(on: root)
        addHDNSoil(on: root)
        addHDNCloth(on: root)
        addHDNBase(on: root)
        addHDNShadow(on: root)
        polishSoftCrossTieSprayMossCrestMaterials(on: root)
    }

    private static func addHDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDNStems(on root: SCNNode) {
        if root.childNode(withName: "htHDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDNBees(on root: SCNNode) {
        if root.childNode(withName: "htHDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDNDew(on root: SCNNode) {
        if root.childNode(withName: "htHDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDNStone(on root: SCNNode) {
        if root.childNode(withName: "htHDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDNBase(on root: SCNNode) {
        if root.childNode(withName: "htHDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
