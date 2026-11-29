import SceneKit
import UIKit

/// Soft HT SoftExtensionWandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtensionWandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERHBlooms(on: root)
        addERHStems(on: root)
        addERHLeaves(on: root)
        addERHBees(on: root)
        addERHDew(on: root)
        addERHGrass(on: root)
        addERHButterfly(on: root)
        addERHStone(on: root)
        addERHSoil(on: root)
        addERHCloth(on: root)
        addERHBase(on: root)
        addERHShadow(on: root)
        polishSoftExtensionWandMossCrestMaterials(on: root)
    }

    private static func addERHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtensionWandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERHStems(on root: SCNNode) {
        if root.childNode(withName: "htERHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtensionWandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtensionWandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERHBees(on root: SCNNode) {
        if root.childNode(withName: "htERHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtensionWandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERHDew(on root: SCNNode) {
        if root.childNode(withName: "htERHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtensionWandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERHGrass(on root: SCNNode) {
        if root.childNode(withName: "htERHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtensionWandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtensionWandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERHStone(on root: SCNNode) {
        if root.childNode(withName: "htERHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtensionWandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERHSoil(on root: SCNNode) {
        if root.childNode(withName: "htERHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softExtensionWandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERHCloth(on root: SCNNode) {
        if root.childNode(withName: "htERHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softExtensionWandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERHBase(on root: SCNNode) {
        if root.childNode(withName: "htERHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softExtensionWandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERHShadow(on root: SCNNode) {
        if root.childNode(withName: "htERHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softExtensionWandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtensionWandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
