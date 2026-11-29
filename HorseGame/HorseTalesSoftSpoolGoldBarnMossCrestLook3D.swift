import SceneKit
import UIKit

/// Soft HT SoftSpoolGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAYBlooms(on: root)
        addKAYStems(on: root)
        addKAYLeaves(on: root)
        addKAYBees(on: root)
        addKAYDew(on: root)
        addKAYGrass(on: root)
        addKAYButterfly(on: root)
        addKAYStone(on: root)
        addKAYSoil(on: root)
        addKAYCloth(on: root)
        addKAYBase(on: root)
        addKAYShadow(on: root)
        polishSoftSpoolGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAYStems(on root: SCNNode) {
        if root.childNode(withName: "htKAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAYBees(on root: SCNNode) {
        if root.childNode(withName: "htKAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAYDew(on root: SCNNode) {
        if root.childNode(withName: "htKAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAYStone(on root: SCNNode) {
        if root.childNode(withName: "htKAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAYBase(on root: SCNNode) {
        if root.childNode(withName: "htKAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
