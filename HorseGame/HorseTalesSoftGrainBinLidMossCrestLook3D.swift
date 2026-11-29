import SceneKit
import UIKit

/// Soft HT SoftGrainBinLidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBinLidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUWBlooms(on: root)
        addAUWStems(on: root)
        addAUWLeaves(on: root)
        addAUWBees(on: root)
        addAUWDew(on: root)
        addAUWGrass(on: root)
        addAUWButterfly(on: root)
        addAUWStone(on: root)
        addAUWSoil(on: root)
        addAUWCloth(on: root)
        addAUWBase(on: root)
        addAUWShadow(on: root)
        polishSoftGrainBinLidMossCrestMaterials(on: root)
    }

    private static func addAUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBinLidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUWStems(on root: SCNNode) {
        if root.childNode(withName: "htAUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBinLidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBinLidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUWBees(on root: SCNNode) {
        if root.childNode(withName: "htAUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBinLidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUWDew(on root: SCNNode) {
        if root.childNode(withName: "htAUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBinLidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBinLidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBinLidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUWStone(on root: SCNNode) {
        if root.childNode(withName: "htAUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBinLidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinLidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinLidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUWBase(on root: SCNNode) {
        if root.childNode(withName: "htAUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinLidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinLidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBinLidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
