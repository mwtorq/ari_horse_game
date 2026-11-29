import SceneKit
import UIKit

/// Soft HT SoftTackShopOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAYBlooms(on: root)
        addHAYStems(on: root)
        addHAYLeaves(on: root)
        addHAYBees(on: root)
        addHAYDew(on: root)
        addHAYGrass(on: root)
        addHAYButterfly(on: root)
        addHAYStone(on: root)
        addHAYSoil(on: root)
        addHAYCloth(on: root)
        addHAYBase(on: root)
        addHAYShadow(on: root)
        polishSoftTackShopOilMossCrestMaterials(on: root)
    }

    private static func addHAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAYStems(on root: SCNNode) {
        if root.childNode(withName: "htHAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAYBees(on root: SCNNode) {
        if root.childNode(withName: "htHAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAYDew(on root: SCNNode) {
        if root.childNode(withName: "htHAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAYStone(on root: SCNNode) {
        if root.childNode(withName: "htHAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAYBase(on root: SCNNode) {
        if root.childNode(withName: "htHAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
