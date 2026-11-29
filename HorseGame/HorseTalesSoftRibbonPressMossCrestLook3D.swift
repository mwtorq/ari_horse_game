import SceneKit
import UIKit

/// Soft HT SoftRibbonPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIONBlooms(on: root)
        addIONStems(on: root)
        addIONLeaves(on: root)
        addIONBees(on: root)
        addIONDew(on: root)
        addIONGrass(on: root)
        addIONButterfly(on: root)
        addIONStone(on: root)
        addIONSoil(on: root)
        addIONCloth(on: root)
        addIONBase(on: root)
        addIONShadow(on: root)
        polishSoftRibbonPressMossCrestMaterials(on: root)
    }

    private static func addIONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIONStems(on root: SCNNode) {
        if root.childNode(withName: "htIONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIONBees(on root: SCNNode) {
        if root.childNode(withName: "htIONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIONDew(on root: SCNNode) {
        if root.childNode(withName: "htIONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIONGrass(on root: SCNNode) {
        if root.childNode(withName: "htIONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIONStone(on root: SCNNode) {
        if root.childNode(withName: "htIONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIONSoil(on root: SCNNode) {
        if root.childNode(withName: "htIONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIONCloth(on root: SCNNode) {
        if root.childNode(withName: "htIONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIONBase(on root: SCNNode) {
        if root.childNode(withName: "htIONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIONShadow(on root: SCNNode) {
        if root.childNode(withName: "htIONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIONShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
