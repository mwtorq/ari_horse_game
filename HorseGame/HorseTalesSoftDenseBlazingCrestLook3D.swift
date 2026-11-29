import SceneKit
import UIKit

/// Soft HT SoftDenseBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbcBlooms(on: root)
        addDbcStems(on: root)
        addDbcLeaves(on: root)
        addDbcBees(on: root)
        addDbcDew(on: root)
        addDbcGrass(on: root)
        addDbcButterfly(on: root)
        addDbcStone(on: root)
        addDbcSoil(on: root)
        addDbcCloth(on: root)
        addDbcBase(on: root)
        addDbcShadow(on: root)
        polishSoftDenseBlazingCrestMaterials(on: root)
    }

    private static func addDbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbcStems(on root: SCNNode) {
        if root.childNode(withName: "htDbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbcBees(on root: SCNNode) {
        if root.childNode(withName: "htDbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbcDew(on root: SCNNode) {
        if root.childNode(withName: "htDbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbcStone(on root: SCNNode) {
        if root.childNode(withName: "htDbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbcBase(on root: SCNNode) {
        if root.childNode(withName: "htDbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
