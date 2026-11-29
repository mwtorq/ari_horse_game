import SceneKit
import UIKit

/// Soft HT SoftBandSawMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandSawMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWHBlooms(on: root)
        addEWHStems(on: root)
        addEWHLeaves(on: root)
        addEWHBees(on: root)
        addEWHDew(on: root)
        addEWHGrass(on: root)
        addEWHButterfly(on: root)
        addEWHStone(on: root)
        addEWHSoil(on: root)
        addEWHCloth(on: root)
        addEWHBase(on: root)
        addEWHShadow(on: root)
        polishSoftBandSawMetalMossCrestMaterials(on: root)
    }

    private static func addEWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandSawMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWHStems(on root: SCNNode) {
        if root.childNode(withName: "htEWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandSawMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandSawMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWHBees(on root: SCNNode) {
        if root.childNode(withName: "htEWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandSawMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWHDew(on root: SCNNode) {
        if root.childNode(withName: "htEWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandSawMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandSawMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandSawMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWHStone(on root: SCNNode) {
        if root.childNode(withName: "htEWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandSawMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandSawMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandSawMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWHBase(on root: SCNNode) {
        if root.childNode(withName: "htEWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandSawMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandSawMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandSawMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
