import SceneKit
import UIKit

/// Soft HT SoftScrollSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDHBlooms(on: root)
        addDDHStems(on: root)
        addDDHLeaves(on: root)
        addDDHBees(on: root)
        addDDHDew(on: root)
        addDDHGrass(on: root)
        addDDHButterfly(on: root)
        addDDHStone(on: root)
        addDDHSoil(on: root)
        addDDHCloth(on: root)
        addDDHBase(on: root)
        addDDHShadow(on: root)
        polishSoftScrollSawMossCrestMaterials(on: root)
    }

    private static func addDDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDHStems(on root: SCNNode) {
        if root.childNode(withName: "htDDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDHBees(on root: SCNNode) {
        if root.childNode(withName: "htDDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDHDew(on root: SCNNode) {
        if root.childNode(withName: "htDDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDHStone(on root: SCNNode) {
        if root.childNode(withName: "htDDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDHBase(on root: SCNNode) {
        if root.childNode(withName: "htDDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
