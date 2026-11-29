import SceneKit
import UIKit

/// Soft HT SoftLabGogglesBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabGogglesBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFNBlooms(on: root)
        addGFNStems(on: root)
        addGFNLeaves(on: root)
        addGFNBees(on: root)
        addGFNDew(on: root)
        addGFNGrass(on: root)
        addGFNButterfly(on: root)
        addGFNStone(on: root)
        addGFNSoil(on: root)
        addGFNCloth(on: root)
        addGFNBase(on: root)
        addGFNShadow(on: root)
        polishSoftLabGogglesBarnMossCrestMaterials(on: root)
    }

    private static func addGFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabGogglesBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFNStems(on root: SCNNode) {
        if root.childNode(withName: "htGFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabGogglesBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabGogglesBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFNBees(on root: SCNNode) {
        if root.childNode(withName: "htGFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabGogglesBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFNDew(on root: SCNNode) {
        if root.childNode(withName: "htGFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabGogglesBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabGogglesBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabGogglesBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFNStone(on root: SCNNode) {
        if root.childNode(withName: "htGFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabGogglesBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLabGogglesBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLabGogglesBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFNBase(on root: SCNNode) {
        if root.childNode(withName: "htGFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLabGogglesBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLabGogglesBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabGogglesBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
