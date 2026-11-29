import SceneKit
import UIKit

/// Soft HT SoftFonioRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFonioRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEGBlooms(on: root)
        addAEGStems(on: root)
        addAEGLeaves(on: root)
        addAEGBees(on: root)
        addAEGDew(on: root)
        addAEGGrass(on: root)
        addAEGButterfly(on: root)
        addAEGStone(on: root)
        addAEGSoil(on: root)
        addAEGCloth(on: root)
        addAEGBase(on: root)
        addAEGShadow(on: root)
        polishSoftFonioRowMossCrestMaterials(on: root)
    }

    private static func addAEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFonioRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEGStems(on root: SCNNode) {
        if root.childNode(withName: "htAEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFonioRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFonioRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEGBees(on root: SCNNode) {
        if root.childNode(withName: "htAEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFonioRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEGDew(on root: SCNNode) {
        if root.childNode(withName: "htAEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFonioRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFonioRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFonioRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEGStone(on root: SCNNode) {
        if root.childNode(withName: "htAEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFonioRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFonioRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFonioRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEGBase(on root: SCNNode) {
        if root.childNode(withName: "htAEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFonioRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFonioRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFonioRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
