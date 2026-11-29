import SceneKit
import UIKit

/// Soft HT SoftShadowRollBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadowRollBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKEBlooms(on: root)
        addGKEStems(on: root)
        addGKELeaves(on: root)
        addGKEBees(on: root)
        addGKEDew(on: root)
        addGKEGrass(on: root)
        addGKEButterfly(on: root)
        addGKEStone(on: root)
        addGKESoil(on: root)
        addGKECloth(on: root)
        addGKEBase(on: root)
        addGKEShadow(on: root)
        polishSoftShadowRollBarnMossCrestMaterials(on: root)
    }

    private static func addGKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadowRollBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKEStems(on root: SCNNode) {
        if root.childNode(withName: "htGKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadowRollBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadowRollBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKEBees(on root: SCNNode) {
        if root.childNode(withName: "htGKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadowRollBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKEDew(on root: SCNNode) {
        if root.childNode(withName: "htGKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadowRollBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadowRollBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadowRollBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKEStone(on root: SCNNode) {
        if root.childNode(withName: "htGKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadowRollBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKESoil(on root: SCNNode) {
        if root.childNode(withName: "htGKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowRollBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKECloth(on root: SCNNode) {
        if root.childNode(withName: "htGKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowRollBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKEBase(on root: SCNNode) {
        if root.childNode(withName: "htGKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowRollBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowRollBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadowRollBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
