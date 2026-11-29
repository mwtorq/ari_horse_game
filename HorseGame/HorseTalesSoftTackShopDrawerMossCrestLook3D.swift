import SceneKit
import UIKit

/// Soft HT SoftTackShopDrawerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopDrawerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAIBlooms(on: root)
        addHAIStems(on: root)
        addHAILeaves(on: root)
        addHAIBees(on: root)
        addHAIDew(on: root)
        addHAIGrass(on: root)
        addHAIButterfly(on: root)
        addHAIStone(on: root)
        addHAISoil(on: root)
        addHAICloth(on: root)
        addHAIBase(on: root)
        addHAIShadow(on: root)
        polishSoftTackShopDrawerMossCrestMaterials(on: root)
    }

    private static func addHAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopDrawerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAIStems(on root: SCNNode) {
        if root.childNode(withName: "htHAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopDrawerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopDrawerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAIBees(on root: SCNNode) {
        if root.childNode(withName: "htHAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopDrawerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAIDew(on root: SCNNode) {
        if root.childNode(withName: "htHAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopDrawerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopDrawerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopDrawerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAIStone(on root: SCNNode) {
        if root.childNode(withName: "htHAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopDrawerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAISoil(on root: SCNNode) {
        if root.childNode(withName: "htHAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopDrawerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAICloth(on root: SCNNode) {
        if root.childNode(withName: "htHAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopDrawerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAIBase(on root: SCNNode) {
        if root.childNode(withName: "htHAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopDrawerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackShopDrawerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopDrawerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
