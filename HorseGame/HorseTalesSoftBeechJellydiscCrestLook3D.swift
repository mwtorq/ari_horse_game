import SceneKit
import UIKit

/// Soft HT SoftBeechJellydiscCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechJellydiscCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGawBlooms(on: root)
        addGawStems(on: root)
        addGawLeaves(on: root)
        addGawBees(on: root)
        addGawDew(on: root)
        addGawGrass(on: root)
        addGawButterfly(on: root)
        addGawStone(on: root)
        addGawSoil(on: root)
        addGawCloth(on: root)
        addGawBase(on: root)
        addGawShadow(on: root)
        polishSoftBeechJellydiscCrestMaterials(on: root)
    }

    private static func addGawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechJellydiscCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGawStems(on root: SCNNode) {
        if root.childNode(withName: "htGawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechJellydiscCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechJellydiscCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGawBees(on root: SCNNode) {
        if root.childNode(withName: "htGawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechJellydiscCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGawDew(on root: SCNNode) {
        if root.childNode(withName: "htGawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechJellydiscCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGawGrass(on root: SCNNode) {
        if root.childNode(withName: "htGawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechJellydiscCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechJellydiscCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGawStone(on root: SCNNode) {
        if root.childNode(withName: "htGawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechJellydiscCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGawSoil(on root: SCNNode) {
        if root.childNode(withName: "htGawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechJellydiscCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGawCloth(on root: SCNNode) {
        if root.childNode(withName: "htGawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechJellydiscCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGawBase(on root: SCNNode) {
        if root.childNode(withName: "htGawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechJellydiscCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGawShadow(on root: SCNNode) {
        if root.childNode(withName: "htGawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGawShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechJellydiscCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechJellydiscCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
