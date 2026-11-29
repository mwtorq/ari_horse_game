import SceneKit
import UIKit

/// Soft HT SoftGelPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGelPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDEBlooms(on: root)
        addBDEStems(on: root)
        addBDELeaves(on: root)
        addBDEBees(on: root)
        addBDEDew(on: root)
        addBDEGrass(on: root)
        addBDEButterfly(on: root)
        addBDEStone(on: root)
        addBDESoil(on: root)
        addBDECloth(on: root)
        addBDEBase(on: root)
        addBDEShadow(on: root)
        polishSoftGelPadMossCrestMaterials(on: root)
    }

    private static func addBDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGelPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDEStems(on root: SCNNode) {
        if root.childNode(withName: "htBDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGelPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGelPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDEBees(on root: SCNNode) {
        if root.childNode(withName: "htBDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGelPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDEDew(on root: SCNNode) {
        if root.childNode(withName: "htBDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGelPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGelPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGelPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDEStone(on root: SCNNode) {
        if root.childNode(withName: "htBDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGelPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDESoil(on root: SCNNode) {
        if root.childNode(withName: "htBDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDECloth(on root: SCNNode) {
        if root.childNode(withName: "htBDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDEBase(on root: SCNNode) {
        if root.childNode(withName: "htBDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGelPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
