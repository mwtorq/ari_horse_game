import SceneKit
import UIKit

/// Soft HT SoftCoverSlipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoverSlipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBYBlooms(on: root)
        addGBYStems(on: root)
        addGBYLeaves(on: root)
        addGBYBees(on: root)
        addGBYDew(on: root)
        addGBYGrass(on: root)
        addGBYButterfly(on: root)
        addGBYStone(on: root)
        addGBYSoil(on: root)
        addGBYCloth(on: root)
        addGBYBase(on: root)
        addGBYShadow(on: root)
        polishSoftCoverSlipBarnMossCrestMaterials(on: root)
    }

    private static func addGBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoverSlipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBYStems(on root: SCNNode) {
        if root.childNode(withName: "htGBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoverSlipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoverSlipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBYBees(on root: SCNNode) {
        if root.childNode(withName: "htGBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoverSlipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBYDew(on root: SCNNode) {
        if root.childNode(withName: "htGBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoverSlipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoverSlipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoverSlipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBYStone(on root: SCNNode) {
        if root.childNode(withName: "htGBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoverSlipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoverSlipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoverSlipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBYBase(on root: SCNNode) {
        if root.childNode(withName: "htGBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoverSlipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoverSlipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoverSlipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
