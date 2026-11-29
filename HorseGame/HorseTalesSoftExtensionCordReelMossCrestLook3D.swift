import SceneKit
import UIKit

/// Soft HT SoftExtensionCordReelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtensionCordReelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEANBlooms(on: root)
        addEANStems(on: root)
        addEANLeaves(on: root)
        addEANBees(on: root)
        addEANDew(on: root)
        addEANGrass(on: root)
        addEANButterfly(on: root)
        addEANStone(on: root)
        addEANSoil(on: root)
        addEANCloth(on: root)
        addEANBase(on: root)
        addEANShadow(on: root)
        polishSoftExtensionCordReelMossCrestMaterials(on: root)
    }

    private static func addEANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtensionCordReelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEANStems(on root: SCNNode) {
        if root.childNode(withName: "htEANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtensionCordReelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtensionCordReelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEANBees(on root: SCNNode) {
        if root.childNode(withName: "htEANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtensionCordReelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEANDew(on root: SCNNode) {
        if root.childNode(withName: "htEANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtensionCordReelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEANGrass(on root: SCNNode) {
        if root.childNode(withName: "htEANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtensionCordReelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtensionCordReelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEANStone(on root: SCNNode) {
        if root.childNode(withName: "htEANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtensionCordReelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEANSoil(on root: SCNNode) {
        if root.childNode(withName: "htEANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softExtensionCordReelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEANCloth(on root: SCNNode) {
        if root.childNode(withName: "htEANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softExtensionCordReelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEANBase(on root: SCNNode) {
        if root.childNode(withName: "htEANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softExtensionCordReelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEANShadow(on root: SCNNode) {
        if root.childNode(withName: "htEANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEANShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softExtensionCordReelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtensionCordReelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
