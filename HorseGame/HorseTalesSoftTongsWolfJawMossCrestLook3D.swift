import SceneKit
import UIKit

/// Soft HT SoftTongsWolfJawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsWolfJawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYHBlooms(on: root)
        addEYHStems(on: root)
        addEYHLeaves(on: root)
        addEYHBees(on: root)
        addEYHDew(on: root)
        addEYHGrass(on: root)
        addEYHButterfly(on: root)
        addEYHStone(on: root)
        addEYHSoil(on: root)
        addEYHCloth(on: root)
        addEYHBase(on: root)
        addEYHShadow(on: root)
        polishSoftTongsWolfJawMossCrestMaterials(on: root)
    }

    private static func addEYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsWolfJawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYHStems(on root: SCNNode) {
        if root.childNode(withName: "htEYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsWolfJawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsWolfJawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYHBees(on root: SCNNode) {
        if root.childNode(withName: "htEYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsWolfJawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYHDew(on root: SCNNode) {
        if root.childNode(withName: "htEYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsWolfJawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsWolfJawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsWolfJawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYHStone(on root: SCNNode) {
        if root.childNode(withName: "htEYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsWolfJawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTongsWolfJawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTongsWolfJawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYHBase(on root: SCNNode) {
        if root.childNode(withName: "htEYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTongsWolfJawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTongsWolfJawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsWolfJawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
