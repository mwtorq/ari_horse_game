import SceneKit
import UIKit

/// Soft HT SoftTriamcinoloneVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriamcinoloneVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHUBlooms(on: root)
        addGHUStems(on: root)
        addGHULeaves(on: root)
        addGHUBees(on: root)
        addGHUDew(on: root)
        addGHUGrass(on: root)
        addGHUButterfly(on: root)
        addGHUStone(on: root)
        addGHUSoil(on: root)
        addGHUCloth(on: root)
        addGHUBase(on: root)
        addGHUShadow(on: root)
        polishSoftTriamcinoloneVialMossCrestMaterials(on: root)
    }

    private static func addGHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriamcinoloneVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHUStems(on root: SCNNode) {
        if root.childNode(withName: "htGHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriamcinoloneVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriamcinoloneVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHUBees(on root: SCNNode) {
        if root.childNode(withName: "htGHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriamcinoloneVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHUDew(on root: SCNNode) {
        if root.childNode(withName: "htGHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriamcinoloneVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriamcinoloneVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriamcinoloneVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHUStone(on root: SCNNode) {
        if root.childNode(withName: "htGHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriamcinoloneVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriamcinoloneVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriamcinoloneVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHUBase(on root: SCNNode) {
        if root.childNode(withName: "htGHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriamcinoloneVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriamcinoloneVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriamcinoloneVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
