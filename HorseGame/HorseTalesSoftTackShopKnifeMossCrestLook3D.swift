import SceneKit
import UIKit

/// Soft HT SoftTackShopKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBEBlooms(on: root)
        addHBEStems(on: root)
        addHBELeaves(on: root)
        addHBEBees(on: root)
        addHBEDew(on: root)
        addHBEGrass(on: root)
        addHBEButterfly(on: root)
        addHBEStone(on: root)
        addHBESoil(on: root)
        addHBECloth(on: root)
        addHBEBase(on: root)
        addHBEShadow(on: root)
        polishSoftTackShopKnifeMossCrestMaterials(on: root)
    }

    private static func addHBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBEStems(on root: SCNNode) {
        if root.childNode(withName: "htHBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBEBees(on root: SCNNode) {
        if root.childNode(withName: "htHBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBEDew(on root: SCNNode) {
        if root.childNode(withName: "htHBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBEStone(on root: SCNNode) {
        if root.childNode(withName: "htHBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBESoil(on root: SCNNode) {
        if root.childNode(withName: "htHBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBECloth(on root: SCNNode) {
        if root.childNode(withName: "htHBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBEBase(on root: SCNNode) {
        if root.childNode(withName: "htHBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
