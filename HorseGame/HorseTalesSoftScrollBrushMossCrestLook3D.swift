import SceneKit
import UIKit

/// Soft HT SoftScrollBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIUBlooms(on: root)
        addJIUStems(on: root)
        addJIULeaves(on: root)
        addJIUBees(on: root)
        addJIUDew(on: root)
        addJIUGrass(on: root)
        addJIUButterfly(on: root)
        addJIUStone(on: root)
        addJIUSoil(on: root)
        addJIUCloth(on: root)
        addJIUBase(on: root)
        addJIUShadow(on: root)
        polishSoftScrollBrushMossCrestMaterials(on: root)
    }

    private static func addJIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIUStems(on root: SCNNode) {
        if root.childNode(withName: "htJIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIUBees(on root: SCNNode) {
        if root.childNode(withName: "htJIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIUDew(on root: SCNNode) {
        if root.childNode(withName: "htJIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIUStone(on root: SCNNode) {
        if root.childNode(withName: "htJIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIUBase(on root: SCNNode) {
        if root.childNode(withName: "htJIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
