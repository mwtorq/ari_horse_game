import SceneKit
import UIKit

/// Soft HT SoftDryCreekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryCreekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQGBlooms(on: root)
        addAQGStems(on: root)
        addAQGLeaves(on: root)
        addAQGBees(on: root)
        addAQGDew(on: root)
        addAQGGrass(on: root)
        addAQGButterfly(on: root)
        addAQGStone(on: root)
        addAQGSoil(on: root)
        addAQGCloth(on: root)
        addAQGBase(on: root)
        addAQGShadow(on: root)
        polishSoftDryCreekMossCrestMaterials(on: root)
    }

    private static func addAQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryCreekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQGStems(on root: SCNNode) {
        if root.childNode(withName: "htAQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryCreekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryCreekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQGBees(on root: SCNNode) {
        if root.childNode(withName: "htAQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryCreekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQGDew(on root: SCNNode) {
        if root.childNode(withName: "htAQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryCreekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryCreekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryCreekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQGStone(on root: SCNNode) {
        if root.childNode(withName: "htAQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryCreekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDryCreekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDryCreekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQGBase(on root: SCNNode) {
        if root.childNode(withName: "htAQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDryCreekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDryCreekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryCreekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
