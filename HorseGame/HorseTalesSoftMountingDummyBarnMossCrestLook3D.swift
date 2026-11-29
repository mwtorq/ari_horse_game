import SceneKit
import UIKit

/// Soft HT SoftMountingDummyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountingDummyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFEBlooms(on: root)
        addGFEStems(on: root)
        addGFELeaves(on: root)
        addGFEBees(on: root)
        addGFEDew(on: root)
        addGFEGrass(on: root)
        addGFEButterfly(on: root)
        addGFEStone(on: root)
        addGFESoil(on: root)
        addGFECloth(on: root)
        addGFEBase(on: root)
        addGFEShadow(on: root)
        polishSoftMountingDummyBarnMossCrestMaterials(on: root)
    }

    private static func addGFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountingDummyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFEStems(on root: SCNNode) {
        if root.childNode(withName: "htGFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountingDummyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountingDummyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFEBees(on root: SCNNode) {
        if root.childNode(withName: "htGFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountingDummyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFEDew(on root: SCNNode) {
        if root.childNode(withName: "htGFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountingDummyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountingDummyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountingDummyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFEStone(on root: SCNNode) {
        if root.childNode(withName: "htGFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountingDummyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFESoil(on root: SCNNode) {
        if root.childNode(withName: "htGFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountingDummyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFECloth(on root: SCNNode) {
        if root.childNode(withName: "htGFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountingDummyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFEBase(on root: SCNNode) {
        if root.childNode(withName: "htGFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountingDummyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountingDummyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountingDummyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
