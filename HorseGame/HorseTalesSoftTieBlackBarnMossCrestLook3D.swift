import SceneKit
import UIKit

/// Soft HT SoftTieBlackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieBlackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMEBlooms(on: root)
        addIMEStems(on: root)
        addIMELeaves(on: root)
        addIMEBees(on: root)
        addIMEDew(on: root)
        addIMEGrass(on: root)
        addIMEButterfly(on: root)
        addIMEStone(on: root)
        addIMESoil(on: root)
        addIMECloth(on: root)
        addIMEBase(on: root)
        addIMEShadow(on: root)
        polishSoftTieBlackBarnMossCrestMaterials(on: root)
    }

    private static func addIMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieBlackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMEStems(on root: SCNNode) {
        if root.childNode(withName: "htIMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieBlackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieBlackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMEBees(on root: SCNNode) {
        if root.childNode(withName: "htIMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieBlackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMEDew(on root: SCNNode) {
        if root.childNode(withName: "htIMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieBlackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieBlackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieBlackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMEStone(on root: SCNNode) {
        if root.childNode(withName: "htIMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieBlackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMESoil(on root: SCNNode) {
        if root.childNode(withName: "htIMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBlackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMECloth(on root: SCNNode) {
        if root.childNode(withName: "htIMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBlackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMEBase(on root: SCNNode) {
        if root.childNode(withName: "htIMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBlackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieBlackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieBlackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
