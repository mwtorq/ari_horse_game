import SceneKit
import UIKit

/// Soft HT SoftEdgeBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJWBlooms(on: root)
        addKJWStems(on: root)
        addKJWLeaves(on: root)
        addKJWBees(on: root)
        addKJWDew(on: root)
        addKJWGrass(on: root)
        addKJWButterfly(on: root)
        addKJWStone(on: root)
        addKJWSoil(on: root)
        addKJWCloth(on: root)
        addKJWBase(on: root)
        addKJWShadow(on: root)
        polishSoftEdgeBrushMossCrestMaterials(on: root)
    }

    private static func addKJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJWStems(on root: SCNNode) {
        if root.childNode(withName: "htKJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJWBees(on root: SCNNode) {
        if root.childNode(withName: "htKJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJWDew(on root: SCNNode) {
        if root.childNode(withName: "htKJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJWStone(on root: SCNNode) {
        if root.childNode(withName: "htKJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJWBase(on root: SCNNode) {
        if root.childNode(withName: "htKJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
