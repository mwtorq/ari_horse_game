import SceneKit
import UIKit

/// Soft HT SoftPrairieGayfeatherCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieGayfeatherCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPgcBlooms(on: root)
        addPgcStems(on: root)
        addPgcLeaves(on: root)
        addPgcBees(on: root)
        addPgcDew(on: root)
        addPgcGrass(on: root)
        addPgcButterfly(on: root)
        addPgcStone(on: root)
        addPgcSoil(on: root)
        addPgcCloth(on: root)
        addPgcBase(on: root)
        addPgcShadow(on: root)
        polishSoftPrairieGayfeatherCrestMaterials(on: root)
    }

    private static func addPgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieGayfeatherCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgcStems(on root: SCNNode) {
        if root.childNode(withName: "htPgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieGayfeatherCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieGayfeatherCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgcBees(on root: SCNNode) {
        if root.childNode(withName: "htPgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieGayfeatherCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgcDew(on root: SCNNode) {
        if root.childNode(withName: "htPgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieGayfeatherCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieGayfeatherCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieGayfeatherCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgcStone(on root: SCNNode) {
        if root.childNode(withName: "htPgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieGayfeatherCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieGayfeatherCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieGayfeatherCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgcBase(on root: SCNNode) {
        if root.childNode(withName: "htPgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieGayfeatherCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieGayfeatherCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieGayfeatherCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
