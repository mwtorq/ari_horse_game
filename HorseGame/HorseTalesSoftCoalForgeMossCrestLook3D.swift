import SceneKit
import UIKit

/// Soft HT SoftCoalForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoalForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYBBlooms(on: root)
        addEYBStems(on: root)
        addEYBLeaves(on: root)
        addEYBBees(on: root)
        addEYBDew(on: root)
        addEYBGrass(on: root)
        addEYBButterfly(on: root)
        addEYBStone(on: root)
        addEYBSoil(on: root)
        addEYBCloth(on: root)
        addEYBBase(on: root)
        addEYBShadow(on: root)
        polishSoftCoalForgeMossCrestMaterials(on: root)
    }

    private static func addEYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoalForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYBStems(on root: SCNNode) {
        if root.childNode(withName: "htEYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoalForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoalForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYBBees(on root: SCNNode) {
        if root.childNode(withName: "htEYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoalForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYBDew(on root: SCNNode) {
        if root.childNode(withName: "htEYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoalForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoalForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoalForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYBStone(on root: SCNNode) {
        if root.childNode(withName: "htEYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoalForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoalForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoalForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYBBase(on root: SCNNode) {
        if root.childNode(withName: "htEYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoalForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoalForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoalForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
