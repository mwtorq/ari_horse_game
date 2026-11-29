import SceneKit
import UIKit

/// Soft HT SoftTackShopShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAEBlooms(on: root)
        addHAEStems(on: root)
        addHAELeaves(on: root)
        addHAEBees(on: root)
        addHAEDew(on: root)
        addHAEGrass(on: root)
        addHAEButterfly(on: root)
        addHAEStone(on: root)
        addHAESoil(on: root)
        addHAECloth(on: root)
        addHAEBase(on: root)
        addHAEShadow(on: root)
        polishSoftTackShopShelfMossCrestMaterials(on: root)
    }

    private static func addHAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAEStems(on root: SCNNode) {
        if root.childNode(withName: "htHAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAEBees(on root: SCNNode) {
        if root.childNode(withName: "htHAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAEDew(on root: SCNNode) {
        if root.childNode(withName: "htHAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAEStone(on root: SCNNode) {
        if root.childNode(withName: "htHAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAESoil(on root: SCNNode) {
        if root.childNode(withName: "htHAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAECloth(on root: SCNNode) {
        if root.childNode(withName: "htHAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAEBase(on root: SCNNode) {
        if root.childNode(withName: "htHAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
