import SceneKit
import UIKit

/// Soft HT IrisBlade accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIrisBladeLook3D {

    static func applyAll(on root: SCNNode) {
        addIrbBlooms(on: root)
        addIrbStems(on: root)
        addIrbLeaves(on: root)
        addIrbBees(on: root)
        addIrbDew(on: root)
        addIrbGrass(on: root)
        addIrbButterfly(on: root)
        addIrbStone(on: root)
        addIrbSoil(on: root)
        addIrbCloth(on: root)
        addIrbBase(on: root)
        addIrbShadow(on: root)
        polishIrisBladeMaterials(on: root)
    }

    private static func addIrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.irisBladeBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.28, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrbStems(on root: SCNNode) {
        if root.childNode(withName: "htIrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.irisBladeStem(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.14, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.irisBladeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.31000000000000005, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIrbBees(on root: SCNNode) {
        if root.childNode(withName: "htIrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.irisBladeBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.38, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrbDew(on root: SCNNode) {
        if root.childNode(withName: "htIrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.irisBladeDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.16, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htIrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.irisBladeGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.30000000000000004, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.irisBladeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.44, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrbStone(on root: SCNNode) {
        if root.childNode(withName: "htIrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.irisBladeStone(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htIrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.irisBladeSoil()
        so.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addIrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htIrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.irisBladeCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIrbBase(on root: SCNNode) {
        if root.childNode(withName: "htIrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.irisBladeBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htIrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.irisBladeShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIrisBladeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
