import SceneKit
import UIKit

/// Soft HT SoftLaurelHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDUBlooms(on: root)
        addJDUStems(on: root)
        addJDULeaves(on: root)
        addJDUBees(on: root)
        addJDUDew(on: root)
        addJDUGrass(on: root)
        addJDUButterfly(on: root)
        addJDUStone(on: root)
        addJDUSoil(on: root)
        addJDUCloth(on: root)
        addJDUBase(on: root)
        addJDUShadow(on: root)
        polishSoftLaurelHookBarnMossCrestMaterials(on: root)
    }

    private static func addJDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDUStems(on root: SCNNode) {
        if root.childNode(withName: "htJDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDUBees(on root: SCNNode) {
        if root.childNode(withName: "htJDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDUDew(on root: SCNNode) {
        if root.childNode(withName: "htJDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDUStone(on root: SCNNode) {
        if root.childNode(withName: "htJDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDUBase(on root: SCNNode) {
        if root.childNode(withName: "htJDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
