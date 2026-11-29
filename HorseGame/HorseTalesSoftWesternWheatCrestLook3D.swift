import SceneKit
import UIKit

/// Soft HT SoftWesternWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWwcBlooms(on: root)
        addWwcStems(on: root)
        addWwcLeaves(on: root)
        addWwcBees(on: root)
        addWwcDew(on: root)
        addWwcGrass(on: root)
        addWwcButterfly(on: root)
        addWwcStone(on: root)
        addWwcSoil(on: root)
        addWwcCloth(on: root)
        addWwcBase(on: root)
        addWwcShadow(on: root)
        polishSoftWesternWheatCrestMaterials(on: root)
    }

    private static func addWwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwcStems(on root: SCNNode) {
        if root.childNode(withName: "htWwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWwcBees(on root: SCNNode) {
        if root.childNode(withName: "htWwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwcDew(on root: SCNNode) {
        if root.childNode(withName: "htWwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htWwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwcStone(on root: SCNNode) {
        if root.childNode(withName: "htWwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htWwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWesternWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htWwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWesternWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwcBase(on root: SCNNode) {
        if root.childNode(withName: "htWwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWesternWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htWwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWesternWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
