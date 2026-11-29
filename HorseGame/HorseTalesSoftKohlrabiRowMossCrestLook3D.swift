import SceneKit
import UIKit

/// Soft HT SoftKohlrabiRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKohlrabiRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIUBlooms(on: root)
        addAIUStems(on: root)
        addAIULeaves(on: root)
        addAIUBees(on: root)
        addAIUDew(on: root)
        addAIUGrass(on: root)
        addAIUButterfly(on: root)
        addAIUStone(on: root)
        addAIUSoil(on: root)
        addAIUCloth(on: root)
        addAIUBase(on: root)
        addAIUShadow(on: root)
        polishSoftKohlrabiRowMossCrestMaterials(on: root)
    }

    private static func addAIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKohlrabiRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIUStems(on root: SCNNode) {
        if root.childNode(withName: "htAIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKohlrabiRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKohlrabiRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIUBees(on root: SCNNode) {
        if root.childNode(withName: "htAIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKohlrabiRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIUDew(on root: SCNNode) {
        if root.childNode(withName: "htAIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKohlrabiRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKohlrabiRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKohlrabiRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIUStone(on root: SCNNode) {
        if root.childNode(withName: "htAIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKohlrabiRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKohlrabiRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKohlrabiRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIUBase(on root: SCNNode) {
        if root.childNode(withName: "htAIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKohlrabiRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKohlrabiRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKohlrabiRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
