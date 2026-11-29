import SceneKit
import UIKit

/// Soft HT SoftMicroscopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMicroscopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBWBlooms(on: root)
        addGBWStems(on: root)
        addGBWLeaves(on: root)
        addGBWBees(on: root)
        addGBWDew(on: root)
        addGBWGrass(on: root)
        addGBWButterfly(on: root)
        addGBWStone(on: root)
        addGBWSoil(on: root)
        addGBWCloth(on: root)
        addGBWBase(on: root)
        addGBWShadow(on: root)
        polishSoftMicroscopeBarnMossCrestMaterials(on: root)
    }

    private static func addGBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMicroscopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBWStems(on root: SCNNode) {
        if root.childNode(withName: "htGBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMicroscopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMicroscopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBWBees(on root: SCNNode) {
        if root.childNode(withName: "htGBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMicroscopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBWDew(on root: SCNNode) {
        if root.childNode(withName: "htGBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMicroscopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMicroscopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMicroscopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBWStone(on root: SCNNode) {
        if root.childNode(withName: "htGBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMicroscopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicroscopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicroscopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBWBase(on root: SCNNode) {
        if root.childNode(withName: "htGBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicroscopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicroscopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMicroscopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
