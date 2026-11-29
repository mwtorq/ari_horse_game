import SceneKit
import UIKit

/// Soft HT SoftElmWoodwartCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElmWoodwartCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFawBlooms(on: root)
        addFawStems(on: root)
        addFawLeaves(on: root)
        addFawBees(on: root)
        addFawDew(on: root)
        addFawGrass(on: root)
        addFawButterfly(on: root)
        addFawStone(on: root)
        addFawSoil(on: root)
        addFawCloth(on: root)
        addFawBase(on: root)
        addFawShadow(on: root)
        polishSoftElmWoodwartCrestMaterials(on: root)
    }

    private static func addFawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softElmWoodwartCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFawStems(on root: SCNNode) {
        if root.childNode(withName: "htFawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softElmWoodwartCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softElmWoodwartCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFawBees(on root: SCNNode) {
        if root.childNode(withName: "htFawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softElmWoodwartCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFawDew(on root: SCNNode) {
        if root.childNode(withName: "htFawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softElmWoodwartCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFawGrass(on root: SCNNode) {
        if root.childNode(withName: "htFawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softElmWoodwartCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softElmWoodwartCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFawStone(on root: SCNNode) {
        if root.childNode(withName: "htFawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softElmWoodwartCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFawSoil(on root: SCNNode) {
        if root.childNode(withName: "htFawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElmWoodwartCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFawCloth(on root: SCNNode) {
        if root.childNode(withName: "htFawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElmWoodwartCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFawBase(on root: SCNNode) {
        if root.childNode(withName: "htFawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElmWoodwartCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFawShadow(on root: SCNNode) {
        if root.childNode(withName: "htFawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFawShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElmWoodwartCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElmWoodwartCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
