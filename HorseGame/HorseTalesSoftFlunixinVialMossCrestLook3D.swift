import SceneKit
import UIKit

/// Soft HT SoftFlunixinVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlunixinVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHNBlooms(on: root)
        addGHNStems(on: root)
        addGHNLeaves(on: root)
        addGHNBees(on: root)
        addGHNDew(on: root)
        addGHNGrass(on: root)
        addGHNButterfly(on: root)
        addGHNStone(on: root)
        addGHNSoil(on: root)
        addGHNCloth(on: root)
        addGHNBase(on: root)
        addGHNShadow(on: root)
        polishSoftFlunixinVialMossCrestMaterials(on: root)
    }

    private static func addGHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlunixinVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHNStems(on root: SCNNode) {
        if root.childNode(withName: "htGHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlunixinVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlunixinVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHNBees(on root: SCNNode) {
        if root.childNode(withName: "htGHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlunixinVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHNDew(on root: SCNNode) {
        if root.childNode(withName: "htGHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlunixinVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlunixinVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlunixinVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHNStone(on root: SCNNode) {
        if root.childNode(withName: "htGHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlunixinVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlunixinVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlunixinVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHNBase(on root: SCNNode) {
        if root.childNode(withName: "htGHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlunixinVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlunixinVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlunixinVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
