import SceneKit
import UIKit

/// Soft HT SoftPeaTunnelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeaTunnelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPHBlooms(on: root)
        addAPHStems(on: root)
        addAPHLeaves(on: root)
        addAPHBees(on: root)
        addAPHDew(on: root)
        addAPHGrass(on: root)
        addAPHButterfly(on: root)
        addAPHStone(on: root)
        addAPHSoil(on: root)
        addAPHCloth(on: root)
        addAPHBase(on: root)
        addAPHShadow(on: root)
        polishSoftPeaTunnelMossCrestMaterials(on: root)
    }

    private static func addAPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeaTunnelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPHStems(on root: SCNNode) {
        if root.childNode(withName: "htAPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeaTunnelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeaTunnelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPHBees(on root: SCNNode) {
        if root.childNode(withName: "htAPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeaTunnelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPHDew(on root: SCNNode) {
        if root.childNode(withName: "htAPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeaTunnelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeaTunnelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeaTunnelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPHStone(on root: SCNNode) {
        if root.childNode(withName: "htAPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeaTunnelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeaTunnelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeaTunnelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPHBase(on root: SCNNode) {
        if root.childNode(withName: "htAPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeaTunnelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeaTunnelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeaTunnelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
