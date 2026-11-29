import SceneKit
import UIKit

/// Soft HT SoftTackShopSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBIBlooms(on: root)
        addHBIStems(on: root)
        addHBILeaves(on: root)
        addHBIBees(on: root)
        addHBIDew(on: root)
        addHBIGrass(on: root)
        addHBIButterfly(on: root)
        addHBIStone(on: root)
        addHBISoil(on: root)
        addHBICloth(on: root)
        addHBIBase(on: root)
        addHBIShadow(on: root)
        polishSoftTackShopSignMossCrestMaterials(on: root)
    }

    private static func addHBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBIStems(on root: SCNNode) {
        if root.childNode(withName: "htHBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBIBees(on root: SCNNode) {
        if root.childNode(withName: "htHBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBIDew(on root: SCNNode) {
        if root.childNode(withName: "htHBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBIStone(on root: SCNNode) {
        if root.childNode(withName: "htHBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBISoil(on root: SCNNode) {
        if root.childNode(withName: "htHBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBICloth(on root: SCNNode) {
        if root.childNode(withName: "htHBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBIBase(on root: SCNNode) {
        if root.childNode(withName: "htHBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
