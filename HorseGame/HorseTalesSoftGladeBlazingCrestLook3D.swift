import SceneKit
import UIKit

/// Soft HT SoftGladeBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGladeBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGlxBlooms(on: root)
        addGlxStems(on: root)
        addGlxLeaves(on: root)
        addGlxBees(on: root)
        addGlxDew(on: root)
        addGlxGrass(on: root)
        addGlxButterfly(on: root)
        addGlxStone(on: root)
        addGlxSoil(on: root)
        addGlxCloth(on: root)
        addGlxBase(on: root)
        addGlxShadow(on: root)
        polishSoftGladeBlazingCrestMaterials(on: root)
    }

    private static func addGlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGladeBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlxStems(on root: SCNNode) {
        if root.childNode(withName: "htGlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGladeBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGladeBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlxBees(on root: SCNNode) {
        if root.childNode(withName: "htGlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGladeBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlxDew(on root: SCNNode) {
        if root.childNode(withName: "htGlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGladeBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGladeBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGladeBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlxStone(on root: SCNNode) {
        if root.childNode(withName: "htGlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGladeBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htGlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGladeBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGladeBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlxBase(on root: SCNNode) {
        if root.childNode(withName: "htGlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGladeBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGladeBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGladeBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
