import SceneKit
import UIKit

/// Soft HT SoftDanishPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDanishPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPEBlooms(on: root)
        addBPEStems(on: root)
        addBPELeaves(on: root)
        addBPEBees(on: root)
        addBPEDew(on: root)
        addBPEGrass(on: root)
        addBPEButterfly(on: root)
        addBPEStone(on: root)
        addBPESoil(on: root)
        addBPECloth(on: root)
        addBPEBase(on: root)
        addBPEShadow(on: root)
        polishSoftDanishPigeonMossCrestMaterials(on: root)
    }

    private static func addBPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDanishPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPEStems(on root: SCNNode) {
        if root.childNode(withName: "htBPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDanishPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDanishPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPEBees(on root: SCNNode) {
        if root.childNode(withName: "htBPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDanishPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPEDew(on root: SCNNode) {
        if root.childNode(withName: "htBPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDanishPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDanishPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDanishPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPEStone(on root: SCNNode) {
        if root.childNode(withName: "htBPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDanishPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPESoil(on root: SCNNode) {
        if root.childNode(withName: "htBPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDanishPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPECloth(on root: SCNNode) {
        if root.childNode(withName: "htBPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDanishPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPEBase(on root: SCNNode) {
        if root.childNode(withName: "htBPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDanishPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDanishPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDanishPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
