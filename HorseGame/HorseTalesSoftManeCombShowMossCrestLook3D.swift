import SceneKit
import UIKit

/// Soft HT SoftManeCombShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeCombShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGANBlooms(on: root)
        addGANStems(on: root)
        addGANLeaves(on: root)
        addGANBees(on: root)
        addGANDew(on: root)
        addGANGrass(on: root)
        addGANButterfly(on: root)
        addGANStone(on: root)
        addGANSoil(on: root)
        addGANCloth(on: root)
        addGANBase(on: root)
        addGANShadow(on: root)
        polishSoftManeCombShowMossCrestMaterials(on: root)
    }

    private static func addGANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeCombShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGANStems(on root: SCNNode) {
        if root.childNode(withName: "htGANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeCombShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeCombShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGANBees(on root: SCNNode) {
        if root.childNode(withName: "htGANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeCombShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGANDew(on root: SCNNode) {
        if root.childNode(withName: "htGANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeCombShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGANGrass(on root: SCNNode) {
        if root.childNode(withName: "htGANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeCombShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeCombShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGANStone(on root: SCNNode) {
        if root.childNode(withName: "htGANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeCombShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGANSoil(on root: SCNNode) {
        if root.childNode(withName: "htGANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManeCombShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGANCloth(on root: SCNNode) {
        if root.childNode(withName: "htGANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManeCombShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGANBase(on root: SCNNode) {
        if root.childNode(withName: "htGANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManeCombShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGANShadow(on root: SCNNode) {
        if root.childNode(withName: "htGANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGANShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManeCombShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeCombShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
