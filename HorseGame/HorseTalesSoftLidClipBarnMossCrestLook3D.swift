import SceneKit
import UIKit

/// Soft HT SoftLidClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAUBlooms(on: root)
        addKAUStems(on: root)
        addKAULeaves(on: root)
        addKAUBees(on: root)
        addKAUDew(on: root)
        addKAUGrass(on: root)
        addKAUButterfly(on: root)
        addKAUStone(on: root)
        addKAUSoil(on: root)
        addKAUCloth(on: root)
        addKAUBase(on: root)
        addKAUShadow(on: root)
        polishSoftLidClipBarnMossCrestMaterials(on: root)
    }

    private static func addKAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAUStems(on root: SCNNode) {
        if root.childNode(withName: "htKAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAUBees(on root: SCNNode) {
        if root.childNode(withName: "htKAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAUDew(on root: SCNNode) {
        if root.childNode(withName: "htKAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAUStone(on root: SCNNode) {
        if root.childNode(withName: "htKAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAUBase(on root: SCNNode) {
        if root.childNode(withName: "htKAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
