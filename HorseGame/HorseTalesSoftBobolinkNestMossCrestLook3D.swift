import SceneKit
import UIKit

/// Soft HT SoftBobolinkNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobolinkNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHWBlooms(on: root)
        addBHWStems(on: root)
        addBHWLeaves(on: root)
        addBHWBees(on: root)
        addBHWDew(on: root)
        addBHWGrass(on: root)
        addBHWButterfly(on: root)
        addBHWStone(on: root)
        addBHWSoil(on: root)
        addBHWCloth(on: root)
        addBHWBase(on: root)
        addBHWShadow(on: root)
        polishSoftBobolinkNestMossCrestMaterials(on: root)
    }

    private static func addBHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobolinkNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHWStems(on root: SCNNode) {
        if root.childNode(withName: "htBHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobolinkNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobolinkNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHWBees(on root: SCNNode) {
        if root.childNode(withName: "htBHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobolinkNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHWDew(on root: SCNNode) {
        if root.childNode(withName: "htBHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobolinkNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobolinkNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobolinkNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHWStone(on root: SCNNode) {
        if root.childNode(withName: "htBHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobolinkNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobolinkNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobolinkNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHWBase(on root: SCNNode) {
        if root.childNode(withName: "htBHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobolinkNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobolinkNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobolinkNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
