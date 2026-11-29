import SceneKit
import UIKit

/// Soft HT SoftShaftBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGEBlooms(on: root)
        addKGEStems(on: root)
        addKGELeaves(on: root)
        addKGEBees(on: root)
        addKGEDew(on: root)
        addKGEGrass(on: root)
        addKGEButterfly(on: root)
        addKGEStone(on: root)
        addKGESoil(on: root)
        addKGECloth(on: root)
        addKGEBase(on: root)
        addKGEShadow(on: root)
        polishSoftShaftBrushMossCrestMaterials(on: root)
    }

    private static func addKGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGEStems(on root: SCNNode) {
        if root.childNode(withName: "htKGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGEBees(on root: SCNNode) {
        if root.childNode(withName: "htKGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGEDew(on root: SCNNode) {
        if root.childNode(withName: "htKGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGEStone(on root: SCNNode) {
        if root.childNode(withName: "htKGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGESoil(on root: SCNNode) {
        if root.childNode(withName: "htKGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGECloth(on root: SCNNode) {
        if root.childNode(withName: "htKGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGEBase(on root: SCNNode) {
        if root.childNode(withName: "htKGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
