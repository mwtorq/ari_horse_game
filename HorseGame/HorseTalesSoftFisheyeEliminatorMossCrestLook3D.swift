import SceneKit
import UIKit

/// Soft HT SoftFisheyeEliminatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFisheyeEliminatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQEBlooms(on: root)
        addEQEStems(on: root)
        addEQELeaves(on: root)
        addEQEBees(on: root)
        addEQEDew(on: root)
        addEQEGrass(on: root)
        addEQEButterfly(on: root)
        addEQEStone(on: root)
        addEQESoil(on: root)
        addEQECloth(on: root)
        addEQEBase(on: root)
        addEQEShadow(on: root)
        polishSoftFisheyeEliminatorMossCrestMaterials(on: root)
    }

    private static func addEQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFisheyeEliminatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQEStems(on root: SCNNode) {
        if root.childNode(withName: "htEQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFisheyeEliminatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFisheyeEliminatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQEBees(on root: SCNNode) {
        if root.childNode(withName: "htEQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFisheyeEliminatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQEDew(on root: SCNNode) {
        if root.childNode(withName: "htEQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFisheyeEliminatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFisheyeEliminatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFisheyeEliminatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQEStone(on root: SCNNode) {
        if root.childNode(withName: "htEQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFisheyeEliminatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQESoil(on root: SCNNode) {
        if root.childNode(withName: "htEQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFisheyeEliminatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQECloth(on root: SCNNode) {
        if root.childNode(withName: "htEQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFisheyeEliminatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQEBase(on root: SCNNode) {
        if root.childNode(withName: "htEQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFisheyeEliminatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFisheyeEliminatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFisheyeEliminatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
