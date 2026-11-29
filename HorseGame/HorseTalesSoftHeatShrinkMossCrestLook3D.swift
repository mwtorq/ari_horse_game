import SceneKit
import UIKit

/// Soft HT SoftHeatShrinkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatShrinkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEBBlooms(on: root)
        addEEBStems(on: root)
        addEEBLeaves(on: root)
        addEEBBees(on: root)
        addEEBDew(on: root)
        addEEBGrass(on: root)
        addEEBButterfly(on: root)
        addEEBStone(on: root)
        addEEBSoil(on: root)
        addEEBCloth(on: root)
        addEEBBase(on: root)
        addEEBShadow(on: root)
        polishSoftHeatShrinkMossCrestMaterials(on: root)
    }

    private static func addEEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatShrinkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEBStems(on root: SCNNode) {
        if root.childNode(withName: "htEEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatShrinkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatShrinkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEBBees(on root: SCNNode) {
        if root.childNode(withName: "htEEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatShrinkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEBDew(on root: SCNNode) {
        if root.childNode(withName: "htEEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatShrinkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatShrinkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatShrinkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEBStone(on root: SCNNode) {
        if root.childNode(withName: "htEEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatShrinkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatShrinkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatShrinkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEBBase(on root: SCNNode) {
        if root.childNode(withName: "htEEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatShrinkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatShrinkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatShrinkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
