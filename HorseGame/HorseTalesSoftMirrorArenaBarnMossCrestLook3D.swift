import SceneKit
import UIKit

/// Soft HT SoftMirrorArenaBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrorArenaBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIQBlooms(on: root)
        addGIQStems(on: root)
        addGIQLeaves(on: root)
        addGIQBees(on: root)
        addGIQDew(on: root)
        addGIQGrass(on: root)
        addGIQButterfly(on: root)
        addGIQStone(on: root)
        addGIQSoil(on: root)
        addGIQCloth(on: root)
        addGIQBase(on: root)
        addGIQShadow(on: root)
        polishSoftMirrorArenaBarnMossCrestMaterials(on: root)
    }

    private static func addGIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrorArenaBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIQStems(on root: SCNNode) {
        if root.childNode(withName: "htGIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrorArenaBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrorArenaBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIQBees(on root: SCNNode) {
        if root.childNode(withName: "htGIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrorArenaBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIQDew(on root: SCNNode) {
        if root.childNode(withName: "htGIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrorArenaBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrorArenaBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrorArenaBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIQStone(on root: SCNNode) {
        if root.childNode(withName: "htGIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrorArenaBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMirrorArenaBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMirrorArenaBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIQBase(on root: SCNNode) {
        if root.childNode(withName: "htGIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMirrorArenaBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMirrorArenaBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrorArenaBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
