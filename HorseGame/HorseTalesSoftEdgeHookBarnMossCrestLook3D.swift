import SceneKit
import UIKit

/// Soft HT SoftEdgeHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJUBlooms(on: root)
        addKJUStems(on: root)
        addKJULeaves(on: root)
        addKJUBees(on: root)
        addKJUDew(on: root)
        addKJUGrass(on: root)
        addKJUButterfly(on: root)
        addKJUStone(on: root)
        addKJUSoil(on: root)
        addKJUCloth(on: root)
        addKJUBase(on: root)
        addKJUShadow(on: root)
        polishSoftEdgeHookBarnMossCrestMaterials(on: root)
    }

    private static func addKJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJUStems(on root: SCNNode) {
        if root.childNode(withName: "htKJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJUBees(on root: SCNNode) {
        if root.childNode(withName: "htKJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJUDew(on root: SCNNode) {
        if root.childNode(withName: "htKJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJUStone(on root: SCNNode) {
        if root.childNode(withName: "htKJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJUBase(on root: SCNNode) {
        if root.childNode(withName: "htKJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
