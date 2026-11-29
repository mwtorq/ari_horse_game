import SceneKit
import UIKit

/// Soft HT SoftScootBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScootBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZYBlooms(on: root)
        addEZYStems(on: root)
        addEZYLeaves(on: root)
        addEZYBees(on: root)
        addEZYDew(on: root)
        addEZYGrass(on: root)
        addEZYButterfly(on: root)
        addEZYStone(on: root)
        addEZYSoil(on: root)
        addEZYCloth(on: root)
        addEZYBase(on: root)
        addEZYShadow(on: root)
        polishSoftScootBootForgeMossCrestMaterials(on: root)
    }

    private static func addEZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScootBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZYStems(on root: SCNNode) {
        if root.childNode(withName: "htEZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScootBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScootBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZYBees(on root: SCNNode) {
        if root.childNode(withName: "htEZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScootBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZYDew(on root: SCNNode) {
        if root.childNode(withName: "htEZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScootBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScootBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScootBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZYStone(on root: SCNNode) {
        if root.childNode(withName: "htEZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScootBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZYBase(on root: SCNNode) {
        if root.childNode(withName: "htEZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScootBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
