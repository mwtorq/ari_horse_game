import SceneKit
import UIKit

/// Soft HT SoftTackShopCropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopCropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHASBlooms(on: root)
        addHASStems(on: root)
        addHASLeaves(on: root)
        addHASBees(on: root)
        addHASDew(on: root)
        addHASGrass(on: root)
        addHASButterfly(on: root)
        addHASStone(on: root)
        addHASSoil(on: root)
        addHASCloth(on: root)
        addHASBase(on: root)
        addHASShadow(on: root)
        polishSoftTackShopCropMossCrestMaterials(on: root)
    }

    private static func addHASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopCropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHASStems(on root: SCNNode) {
        if root.childNode(withName: "htHASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopCropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopCropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHASBees(on root: SCNNode) {
        if root.childNode(withName: "htHASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopCropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHASDew(on root: SCNNode) {
        if root.childNode(withName: "htHASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopCropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHASGrass(on root: SCNNode) {
        if root.childNode(withName: "htHASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopCropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopCropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHASStone(on root: SCNNode) {
        if root.childNode(withName: "htHASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopCropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHASSoil(on root: SCNNode) {
        if root.childNode(withName: "htHASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopCropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHASCloth(on root: SCNNode) {
        if root.childNode(withName: "htHASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopCropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHASBase(on root: SCNNode) {
        if root.childNode(withName: "htHASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopCropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHASShadow(on root: SCNNode) {
        if root.childNode(withName: "htHASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHASShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopCropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopCropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
