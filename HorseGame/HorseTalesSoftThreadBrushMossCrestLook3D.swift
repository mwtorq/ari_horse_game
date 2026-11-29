import SceneKit
import UIKit

/// Soft HT SoftThreadBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYUBlooms(on: root)
        addJYUStems(on: root)
        addJYULeaves(on: root)
        addJYUBees(on: root)
        addJYUDew(on: root)
        addJYUGrass(on: root)
        addJYUButterfly(on: root)
        addJYUStone(on: root)
        addJYUSoil(on: root)
        addJYUCloth(on: root)
        addJYUBase(on: root)
        addJYUShadow(on: root)
        polishSoftThreadBrushMossCrestMaterials(on: root)
    }

    private static func addJYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYUStems(on root: SCNNode) {
        if root.childNode(withName: "htJYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYUBees(on root: SCNNode) {
        if root.childNode(withName: "htJYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYUDew(on root: SCNNode) {
        if root.childNode(withName: "htJYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYUStone(on root: SCNNode) {
        if root.childNode(withName: "htJYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYUBase(on root: SCNNode) {
        if root.childNode(withName: "htJYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
