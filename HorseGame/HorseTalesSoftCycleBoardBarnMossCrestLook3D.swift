import SceneKit
import UIKit

/// Soft HT SoftCycleBoardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCycleBoardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDEBlooms(on: root)
        addGDEStems(on: root)
        addGDELeaves(on: root)
        addGDEBees(on: root)
        addGDEDew(on: root)
        addGDEGrass(on: root)
        addGDEButterfly(on: root)
        addGDEStone(on: root)
        addGDESoil(on: root)
        addGDECloth(on: root)
        addGDEBase(on: root)
        addGDEShadow(on: root)
        polishSoftCycleBoardBarnMossCrestMaterials(on: root)
    }

    private static func addGDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCycleBoardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDEStems(on root: SCNNode) {
        if root.childNode(withName: "htGDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCycleBoardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCycleBoardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDEBees(on root: SCNNode) {
        if root.childNode(withName: "htGDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCycleBoardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDEDew(on root: SCNNode) {
        if root.childNode(withName: "htGDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCycleBoardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCycleBoardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCycleBoardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDEStone(on root: SCNNode) {
        if root.childNode(withName: "htGDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCycleBoardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDESoil(on root: SCNNode) {
        if root.childNode(withName: "htGDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCycleBoardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDECloth(on root: SCNNode) {
        if root.childNode(withName: "htGDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCycleBoardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDEBase(on root: SCNNode) {
        if root.childNode(withName: "htGDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCycleBoardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCycleBoardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCycleBoardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
