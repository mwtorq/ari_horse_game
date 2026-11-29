import SceneKit
import UIKit

/// Soft HT SoftTackShopBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAUBlooms(on: root)
        addHAUStems(on: root)
        addHAULeaves(on: root)
        addHAUBees(on: root)
        addHAUDew(on: root)
        addHAUGrass(on: root)
        addHAUButterfly(on: root)
        addHAUStone(on: root)
        addHAUSoil(on: root)
        addHAUCloth(on: root)
        addHAUBase(on: root)
        addHAUShadow(on: root)
        polishSoftTackShopBlanketMossCrestMaterials(on: root)
    }

    private static func addHAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAUStems(on root: SCNNode) {
        if root.childNode(withName: "htHAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAUBees(on root: SCNNode) {
        if root.childNode(withName: "htHAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAUDew(on root: SCNNode) {
        if root.childNode(withName: "htHAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAUStone(on root: SCNNode) {
        if root.childNode(withName: "htHAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAUBase(on root: SCNNode) {
        if root.childNode(withName: "htHAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackShopBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
