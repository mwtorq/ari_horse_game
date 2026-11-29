import SceneKit
import UIKit

/// Soft HT SoftStarBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQEBlooms(on: root)
        addJQEStems(on: root)
        addJQELeaves(on: root)
        addJQEBees(on: root)
        addJQEDew(on: root)
        addJQEGrass(on: root)
        addJQEButterfly(on: root)
        addJQEStone(on: root)
        addJQESoil(on: root)
        addJQECloth(on: root)
        addJQEBase(on: root)
        addJQEShadow(on: root)
        polishSoftStarBrushMossCrestMaterials(on: root)
    }

    private static func addJQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQEStems(on root: SCNNode) {
        if root.childNode(withName: "htJQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQEBees(on root: SCNNode) {
        if root.childNode(withName: "htJQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQEDew(on root: SCNNode) {
        if root.childNode(withName: "htJQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQEStone(on root: SCNNode) {
        if root.childNode(withName: "htJQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQESoil(on root: SCNNode) {
        if root.childNode(withName: "htJQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQECloth(on root: SCNNode) {
        if root.childNode(withName: "htJQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQEBase(on root: SCNNode) {
        if root.childNode(withName: "htJQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
