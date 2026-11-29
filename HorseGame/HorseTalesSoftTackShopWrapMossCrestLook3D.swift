import SceneKit
import UIKit

/// Soft HT SoftTackShopWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAXBlooms(on: root)
        addHAXStems(on: root)
        addHAXLeaves(on: root)
        addHAXBees(on: root)
        addHAXDew(on: root)
        addHAXGrass(on: root)
        addHAXButterfly(on: root)
        addHAXStone(on: root)
        addHAXSoil(on: root)
        addHAXCloth(on: root)
        addHAXBase(on: root)
        addHAXShadow(on: root)
        polishSoftTackShopWrapMossCrestMaterials(on: root)
    }

    private static func addHAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAXStems(on root: SCNNode) {
        if root.childNode(withName: "htHAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAXBees(on root: SCNNode) {
        if root.childNode(withName: "htHAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAXDew(on root: SCNNode) {
        if root.childNode(withName: "htHAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAXStone(on root: SCNNode) {
        if root.childNode(withName: "htHAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAXBase(on root: SCNNode) {
        if root.childNode(withName: "htHAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackShopWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
