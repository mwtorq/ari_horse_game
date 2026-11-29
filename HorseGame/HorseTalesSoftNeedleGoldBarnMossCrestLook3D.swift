import SceneKit
import UIKit

/// Soft HT SoftNeedleGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCEBlooms(on: root)
        addKCEStems(on: root)
        addKCELeaves(on: root)
        addKCEBees(on: root)
        addKCEDew(on: root)
        addKCEGrass(on: root)
        addKCEButterfly(on: root)
        addKCEStone(on: root)
        addKCESoil(on: root)
        addKCECloth(on: root)
        addKCEBase(on: root)
        addKCEShadow(on: root)
        polishSoftNeedleGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCEStems(on root: SCNNode) {
        if root.childNode(withName: "htKCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCEBees(on root: SCNNode) {
        if root.childNode(withName: "htKCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCEDew(on root: SCNNode) {
        if root.childNode(withName: "htKCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCEStone(on root: SCNNode) {
        if root.childNode(withName: "htKCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCESoil(on root: SCNNode) {
        if root.childNode(withName: "htKCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCECloth(on root: SCNNode) {
        if root.childNode(withName: "htKCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCEBase(on root: SCNNode) {
        if root.childNode(withName: "htKCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
