import SceneKit
import UIKit

/// Soft HT SoftRecipSawMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRecipSawMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWNBlooms(on: root)
        addEWNStems(on: root)
        addEWNLeaves(on: root)
        addEWNBees(on: root)
        addEWNDew(on: root)
        addEWNGrass(on: root)
        addEWNButterfly(on: root)
        addEWNStone(on: root)
        addEWNSoil(on: root)
        addEWNCloth(on: root)
        addEWNBase(on: root)
        addEWNShadow(on: root)
        polishSoftRecipSawMetalMossCrestMaterials(on: root)
    }

    private static func addEWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRecipSawMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWNStems(on root: SCNNode) {
        if root.childNode(withName: "htEWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRecipSawMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRecipSawMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWNBees(on root: SCNNode) {
        if root.childNode(withName: "htEWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRecipSawMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWNDew(on root: SCNNode) {
        if root.childNode(withName: "htEWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRecipSawMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRecipSawMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRecipSawMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWNStone(on root: SCNNode) {
        if root.childNode(withName: "htEWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRecipSawMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRecipSawMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRecipSawMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWNBase(on root: SCNNode) {
        if root.childNode(withName: "htEWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRecipSawMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRecipSawMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRecipSawMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
