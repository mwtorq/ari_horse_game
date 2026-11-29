import SceneKit
import UIKit

/// Soft HT SoftDormosedanGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDormosedanGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEEBlooms(on: root)
        addFEEStems(on: root)
        addFEELeaves(on: root)
        addFEEBees(on: root)
        addFEEDew(on: root)
        addFEEGrass(on: root)
        addFEEButterfly(on: root)
        addFEEStone(on: root)
        addFEESoil(on: root)
        addFEECloth(on: root)
        addFEEBase(on: root)
        addFEEShadow(on: root)
        polishSoftDormosedanGelMossCrestMaterials(on: root)
    }

    private static func addFEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDormosedanGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEEStems(on root: SCNNode) {
        if root.childNode(withName: "htFEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDormosedanGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDormosedanGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEEBees(on root: SCNNode) {
        if root.childNode(withName: "htFEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDormosedanGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEEDew(on root: SCNNode) {
        if root.childNode(withName: "htFEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDormosedanGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDormosedanGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDormosedanGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEEStone(on root: SCNNode) {
        if root.childNode(withName: "htFEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDormosedanGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEESoil(on root: SCNNode) {
        if root.childNode(withName: "htFEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDormosedanGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEECloth(on root: SCNNode) {
        if root.childNode(withName: "htFEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDormosedanGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEEBase(on root: SCNNode) {
        if root.childNode(withName: "htFEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDormosedanGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDormosedanGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDormosedanGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
