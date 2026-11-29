import SceneKit
import UIKit

/// Soft HT SoftTackShopCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAVBlooms(on: root)
        addHAVStems(on: root)
        addHAVLeaves(on: root)
        addHAVBees(on: root)
        addHAVDew(on: root)
        addHAVGrass(on: root)
        addHAVButterfly(on: root)
        addHAVStone(on: root)
        addHAVSoil(on: root)
        addHAVCloth(on: root)
        addHAVBase(on: root)
        addHAVShadow(on: root)
        polishSoftTackShopCoolerMossCrestMaterials(on: root)
    }

    private static func addHAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAVStems(on root: SCNNode) {
        if root.childNode(withName: "htHAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAVBees(on root: SCNNode) {
        if root.childNode(withName: "htHAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAVDew(on root: SCNNode) {
        if root.childNode(withName: "htHAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAVStone(on root: SCNNode) {
        if root.childNode(withName: "htHAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAVBase(on root: SCNNode) {
        if root.childNode(withName: "htHAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
