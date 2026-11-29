import SceneKit
import UIKit

/// Soft HT SoftCrestSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVEBlooms(on: root)
        addJVEStems(on: root)
        addJVELeaves(on: root)
        addJVEBees(on: root)
        addJVEDew(on: root)
        addJVEGrass(on: root)
        addJVEButterfly(on: root)
        addJVEStone(on: root)
        addJVESoil(on: root)
        addJVECloth(on: root)
        addJVEBase(on: root)
        addJVEShadow(on: root)
        polishSoftCrestSprayMossCrestMaterials(on: root)
    }

    private static func addJVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVEStems(on root: SCNNode) {
        if root.childNode(withName: "htJVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVEBees(on root: SCNNode) {
        if root.childNode(withName: "htJVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVEDew(on root: SCNNode) {
        if root.childNode(withName: "htJVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVEStone(on root: SCNNode) {
        if root.childNode(withName: "htJVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVESoil(on root: SCNNode) {
        if root.childNode(withName: "htJVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVECloth(on root: SCNNode) {
        if root.childNode(withName: "htJVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVEBase(on root: SCNNode) {
        if root.childNode(withName: "htJVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
