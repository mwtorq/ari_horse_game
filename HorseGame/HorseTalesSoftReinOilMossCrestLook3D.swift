import SceneKit
import UIKit

/// Soft HT SoftReinOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUNBlooms(on: root)
        addHUNStems(on: root)
        addHUNLeaves(on: root)
        addHUNBees(on: root)
        addHUNDew(on: root)
        addHUNGrass(on: root)
        addHUNButterfly(on: root)
        addHUNStone(on: root)
        addHUNSoil(on: root)
        addHUNCloth(on: root)
        addHUNBase(on: root)
        addHUNShadow(on: root)
        polishSoftReinOilMossCrestMaterials(on: root)
    }

    private static func addHUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUNStems(on root: SCNNode) {
        if root.childNode(withName: "htHUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUNBees(on root: SCNNode) {
        if root.childNode(withName: "htHUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUNDew(on root: SCNNode) {
        if root.childNode(withName: "htHUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUNStone(on root: SCNNode) {
        if root.childNode(withName: "htHUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUNBase(on root: SCNNode) {
        if root.childNode(withName: "htHUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
