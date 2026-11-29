import SceneKit
import UIKit

/// Soft HT SoftStableRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVEBlooms(on: root)
        addAVEStems(on: root)
        addAVELeaves(on: root)
        addAVEBees(on: root)
        addAVEDew(on: root)
        addAVEGrass(on: root)
        addAVEButterfly(on: root)
        addAVEStone(on: root)
        addAVESoil(on: root)
        addAVECloth(on: root)
        addAVEBase(on: root)
        addAVEShadow(on: root)
        polishSoftStableRakeMossCrestMaterials(on: root)
    }

    private static func addAVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVEStems(on root: SCNNode) {
        if root.childNode(withName: "htAVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVEBees(on root: SCNNode) {
        if root.childNode(withName: "htAVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVEDew(on root: SCNNode) {
        if root.childNode(withName: "htAVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVEStone(on root: SCNNode) {
        if root.childNode(withName: "htAVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVESoil(on root: SCNNode) {
        if root.childNode(withName: "htAVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVECloth(on root: SCNNode) {
        if root.childNode(withName: "htAVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVEBase(on root: SCNNode) {
        if root.childNode(withName: "htAVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
