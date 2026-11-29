import SceneKit
import UIKit

/// Soft HT SoftTackShopSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAZBlooms(on: root)
        addHAZStems(on: root)
        addHAZLeaves(on: root)
        addHAZBees(on: root)
        addHAZDew(on: root)
        addHAZGrass(on: root)
        addHAZButterfly(on: root)
        addHAZStone(on: root)
        addHAZSoil(on: root)
        addHAZCloth(on: root)
        addHAZBase(on: root)
        addHAZShadow(on: root)
        polishSoftTackShopSoapMossCrestMaterials(on: root)
    }

    private static func addHAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAZStems(on root: SCNNode) {
        if root.childNode(withName: "htHAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAZBees(on root: SCNNode) {
        if root.childNode(withName: "htHAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAZDew(on root: SCNNode) {
        if root.childNode(withName: "htHAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAZStone(on root: SCNNode) {
        if root.childNode(withName: "htHAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAZBase(on root: SCNNode) {
        if root.childNode(withName: "htHAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
