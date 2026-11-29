import SceneKit
import UIKit

/// Soft HT SoftTackShopLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHALBlooms(on: root)
        addHALStems(on: root)
        addHALLeaves(on: root)
        addHALBees(on: root)
        addHALDew(on: root)
        addHALGrass(on: root)
        addHALButterfly(on: root)
        addHALStone(on: root)
        addHALSoil(on: root)
        addHALCloth(on: root)
        addHALBase(on: root)
        addHALShadow(on: root)
        polishSoftTackShopLampMossCrestMaterials(on: root)
    }

    private static func addHALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHALStems(on root: SCNNode) {
        if root.childNode(withName: "htHALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHALBees(on root: SCNNode) {
        if root.childNode(withName: "htHALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHALDew(on root: SCNNode) {
        if root.childNode(withName: "htHALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHALGrass(on root: SCNNode) {
        if root.childNode(withName: "htHALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHALStone(on root: SCNNode) {
        if root.childNode(withName: "htHALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHALSoil(on root: SCNNode) {
        if root.childNode(withName: "htHALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHALCloth(on root: SCNNode) {
        if root.childNode(withName: "htHALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHALBase(on root: SCNNode) {
        if root.childNode(withName: "htHALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHALShadow(on root: SCNNode) {
        if root.childNode(withName: "htHALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHALShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackShopLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
