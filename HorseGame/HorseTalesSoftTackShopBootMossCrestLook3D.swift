import SceneKit
import UIKit

/// Soft HT SoftTackShopBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAPBlooms(on: root)
        addHAPStems(on: root)
        addHAPLeaves(on: root)
        addHAPBees(on: root)
        addHAPDew(on: root)
        addHAPGrass(on: root)
        addHAPButterfly(on: root)
        addHAPStone(on: root)
        addHAPSoil(on: root)
        addHAPCloth(on: root)
        addHAPBase(on: root)
        addHAPShadow(on: root)
        polishSoftTackShopBootMossCrestMaterials(on: root)
    }

    private static func addHAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAPStems(on root: SCNNode) {
        if root.childNode(withName: "htHAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAPBees(on root: SCNNode) {
        if root.childNode(withName: "htHAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAPDew(on root: SCNNode) {
        if root.childNode(withName: "htHAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAPStone(on root: SCNNode) {
        if root.childNode(withName: "htHAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAPBase(on root: SCNNode) {
        if root.childNode(withName: "htHAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
