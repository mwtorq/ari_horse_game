import SceneKit
import UIKit

/// Soft HT SoftEmblemHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTUBlooms(on: root)
        addJTUStems(on: root)
        addJTULeaves(on: root)
        addJTUBees(on: root)
        addJTUDew(on: root)
        addJTUGrass(on: root)
        addJTUButterfly(on: root)
        addJTUStone(on: root)
        addJTUSoil(on: root)
        addJTUCloth(on: root)
        addJTUBase(on: root)
        addJTUShadow(on: root)
        polishSoftEmblemHookBarnMossCrestMaterials(on: root)
    }

    private static func addJTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTUStems(on root: SCNNode) {
        if root.childNode(withName: "htJTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTUBees(on root: SCNNode) {
        if root.childNode(withName: "htJTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTUDew(on root: SCNNode) {
        if root.childNode(withName: "htJTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTUStone(on root: SCNNode) {
        if root.childNode(withName: "htJTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTUBase(on root: SCNNode) {
        if root.childNode(withName: "htJTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
