import SceneKit
import UIKit

/// Soft HT SoftSoyPodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoyPodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADEBlooms(on: root)
        addADEStems(on: root)
        addADELeaves(on: root)
        addADEBees(on: root)
        addADEDew(on: root)
        addADEGrass(on: root)
        addADEButterfly(on: root)
        addADEStone(on: root)
        addADESoil(on: root)
        addADECloth(on: root)
        addADEBase(on: root)
        addADEShadow(on: root)
        polishSoftSoyPodMossCrestMaterials(on: root)
    }

    private static func addADEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoyPodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADEStems(on root: SCNNode) {
        if root.childNode(withName: "htADEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoyPodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADELeaves(on root: SCNNode) {
        if root.childNode(withName: "htADELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoyPodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADEBees(on root: SCNNode) {
        if root.childNode(withName: "htADEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoyPodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADEDew(on root: SCNNode) {
        if root.childNode(withName: "htADEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoyPodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADEGrass(on root: SCNNode) {
        if root.childNode(withName: "htADEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoyPodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoyPodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADEStone(on root: SCNNode) {
        if root.childNode(withName: "htADEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoyPodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADESoil(on root: SCNNode) {
        if root.childNode(withName: "htADESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoyPodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADECloth(on root: SCNNode) {
        if root.childNode(withName: "htADECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoyPodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADEBase(on root: SCNNode) {
        if root.childNode(withName: "htADEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoyPodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADEShadow(on root: SCNNode) {
        if root.childNode(withName: "htADEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoyPodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoyPodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
