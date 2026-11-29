import SceneKit
import UIKit

/// Soft HT SoftTackShopHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBCBlooms(on: root)
        addHBCStems(on: root)
        addHBCLeaves(on: root)
        addHBCBees(on: root)
        addHBCDew(on: root)
        addHBCGrass(on: root)
        addHBCButterfly(on: root)
        addHBCStone(on: root)
        addHBCSoil(on: root)
        addHBCCloth(on: root)
        addHBCBase(on: root)
        addHBCShadow(on: root)
        polishSoftTackShopHoofMossCrestMaterials(on: root)
    }

    private static func addHBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBCStems(on root: SCNNode) {
        if root.childNode(withName: "htHBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBCBees(on root: SCNNode) {
        if root.childNode(withName: "htHBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBCDew(on root: SCNNode) {
        if root.childNode(withName: "htHBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBCStone(on root: SCNNode) {
        if root.childNode(withName: "htHBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBCBase(on root: SCNNode) {
        if root.childNode(withName: "htHBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
