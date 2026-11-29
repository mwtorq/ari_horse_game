import SceneKit
import UIKit

/// Soft HT SoftShaftGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFWBlooms(on: root)
        addKFWStems(on: root)
        addKFWLeaves(on: root)
        addKFWBees(on: root)
        addKFWDew(on: root)
        addKFWGrass(on: root)
        addKFWButterfly(on: root)
        addKFWStone(on: root)
        addKFWSoil(on: root)
        addKFWCloth(on: root)
        addKFWBase(on: root)
        addKFWShadow(on: root)
        polishSoftShaftGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFWStems(on root: SCNNode) {
        if root.childNode(withName: "htKFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFWBees(on root: SCNNode) {
        if root.childNode(withName: "htKFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFWDew(on root: SCNNode) {
        if root.childNode(withName: "htKFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFWStone(on root: SCNNode) {
        if root.childNode(withName: "htKFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFWBase(on root: SCNNode) {
        if root.childNode(withName: "htKFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
