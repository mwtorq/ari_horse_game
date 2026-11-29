import SceneKit
import UIKit

/// Soft HT SoftButeoNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButeoNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKBBlooms(on: root)
        addBKBStems(on: root)
        addBKBLeaves(on: root)
        addBKBBees(on: root)
        addBKBDew(on: root)
        addBKBGrass(on: root)
        addBKBButterfly(on: root)
        addBKBStone(on: root)
        addBKBSoil(on: root)
        addBKBCloth(on: root)
        addBKBBase(on: root)
        addBKBShadow(on: root)
        polishSoftButeoNestMossCrestMaterials(on: root)
    }

    private static func addBKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softButeoNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKBStems(on root: SCNNode) {
        if root.childNode(withName: "htBKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softButeoNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softButeoNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKBBees(on root: SCNNode) {
        if root.childNode(withName: "htBKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softButeoNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKBDew(on root: SCNNode) {
        if root.childNode(withName: "htBKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softButeoNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softButeoNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softButeoNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKBStone(on root: SCNNode) {
        if root.childNode(withName: "htBKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softButeoNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButeoNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButeoNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKBBase(on root: SCNNode) {
        if root.childNode(withName: "htBKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButeoNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButeoNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButeoNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
