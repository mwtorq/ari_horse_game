import SceneKit
import UIKit

/// Soft HT SoftFlycatcherNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlycatcherNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIEBlooms(on: root)
        addBIEStems(on: root)
        addBIELeaves(on: root)
        addBIEBees(on: root)
        addBIEDew(on: root)
        addBIEGrass(on: root)
        addBIEButterfly(on: root)
        addBIEStone(on: root)
        addBIESoil(on: root)
        addBIECloth(on: root)
        addBIEBase(on: root)
        addBIEShadow(on: root)
        polishSoftFlycatcherNestMossCrestMaterials(on: root)
    }

    private static func addBIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlycatcherNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIEStems(on root: SCNNode) {
        if root.childNode(withName: "htBIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlycatcherNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlycatcherNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIEBees(on root: SCNNode) {
        if root.childNode(withName: "htBIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlycatcherNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIEDew(on root: SCNNode) {
        if root.childNode(withName: "htBIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlycatcherNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlycatcherNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlycatcherNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIEStone(on root: SCNNode) {
        if root.childNode(withName: "htBIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlycatcherNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIESoil(on root: SCNNode) {
        if root.childNode(withName: "htBIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlycatcherNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIECloth(on root: SCNNode) {
        if root.childNode(withName: "htBIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlycatcherNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIEBase(on root: SCNNode) {
        if root.childNode(withName: "htBIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlycatcherNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlycatcherNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlycatcherNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
