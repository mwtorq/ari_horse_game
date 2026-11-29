import SceneKit
import UIKit

/// Soft HT SoftSashHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISUBlooms(on: root)
        addISUStems(on: root)
        addISULeaves(on: root)
        addISUBees(on: root)
        addISUDew(on: root)
        addISUGrass(on: root)
        addISUButterfly(on: root)
        addISUStone(on: root)
        addISUSoil(on: root)
        addISUCloth(on: root)
        addISUBase(on: root)
        addISUShadow(on: root)
        polishSoftSashHookBarnMossCrestMaterials(on: root)
    }

    private static func addISUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISUStems(on root: SCNNode) {
        if root.childNode(withName: "htISUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISULeaves(on root: SCNNode) {
        if root.childNode(withName: "htISULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISUBees(on root: SCNNode) {
        if root.childNode(withName: "htISUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISUDew(on root: SCNNode) {
        if root.childNode(withName: "htISUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISUGrass(on root: SCNNode) {
        if root.childNode(withName: "htISUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISUStone(on root: SCNNode) {
        if root.childNode(withName: "htISUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISUSoil(on root: SCNNode) {
        if root.childNode(withName: "htISUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISUCloth(on root: SCNNode) {
        if root.childNode(withName: "htISUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISUBase(on root: SCNNode) {
        if root.childNode(withName: "htISUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISUShadow(on root: SCNNode) {
        if root.childNode(withName: "htISUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
