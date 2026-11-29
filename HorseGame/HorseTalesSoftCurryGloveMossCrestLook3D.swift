import SceneKit
import UIKit

/// Soft HT SoftCurryGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurryGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBWBlooms(on: root)
        addBBWStems(on: root)
        addBBWLeaves(on: root)
        addBBWBees(on: root)
        addBBWDew(on: root)
        addBBWGrass(on: root)
        addBBWButterfly(on: root)
        addBBWStone(on: root)
        addBBWSoil(on: root)
        addBBWCloth(on: root)
        addBBWBase(on: root)
        addBBWShadow(on: root)
        polishSoftCurryGloveMossCrestMaterials(on: root)
    }

    private static func addBBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurryGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBWStems(on root: SCNNode) {
        if root.childNode(withName: "htBBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurryGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurryGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBWBees(on root: SCNNode) {
        if root.childNode(withName: "htBBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurryGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBWDew(on root: SCNNode) {
        if root.childNode(withName: "htBBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurryGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurryGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurryGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBWStone(on root: SCNNode) {
        if root.childNode(withName: "htBBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurryGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCurryGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCurryGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBWBase(on root: SCNNode) {
        if root.childNode(withName: "htBBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCurryGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCurryGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurryGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
