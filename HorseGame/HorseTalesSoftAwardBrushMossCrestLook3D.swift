import SceneKit
import UIKit

/// Soft HT SoftAwardBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAEBlooms(on: root)
        addJAEStems(on: root)
        addJAELeaves(on: root)
        addJAEBees(on: root)
        addJAEDew(on: root)
        addJAEGrass(on: root)
        addJAEButterfly(on: root)
        addJAEStone(on: root)
        addJAESoil(on: root)
        addJAECloth(on: root)
        addJAEBase(on: root)
        addJAEShadow(on: root)
        polishSoftAwardBrushMossCrestMaterials(on: root)
    }

    private static func addJAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAEStems(on root: SCNNode) {
        if root.childNode(withName: "htJAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAEBees(on root: SCNNode) {
        if root.childNode(withName: "htJAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAEDew(on root: SCNNode) {
        if root.childNode(withName: "htJAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAEStone(on root: SCNNode) {
        if root.childNode(withName: "htJAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAESoil(on root: SCNNode) {
        if root.childNode(withName: "htJAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAECloth(on root: SCNNode) {
        if root.childNode(withName: "htJAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAEBase(on root: SCNNode) {
        if root.childNode(withName: "htJAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
