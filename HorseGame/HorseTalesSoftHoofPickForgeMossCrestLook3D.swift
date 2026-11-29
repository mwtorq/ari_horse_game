import SceneKit
import UIKit

/// Soft HT SoftHoofPickForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPickForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZGBlooms(on: root)
        addEZGStems(on: root)
        addEZGLeaves(on: root)
        addEZGBees(on: root)
        addEZGDew(on: root)
        addEZGGrass(on: root)
        addEZGButterfly(on: root)
        addEZGStone(on: root)
        addEZGSoil(on: root)
        addEZGCloth(on: root)
        addEZGBase(on: root)
        addEZGShadow(on: root)
        polishSoftHoofPickForgeMossCrestMaterials(on: root)
    }

    private static func addEZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPickForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZGStems(on root: SCNNode) {
        if root.childNode(withName: "htEZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPickForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPickForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZGBees(on root: SCNNode) {
        if root.childNode(withName: "htEZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPickForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZGDew(on root: SCNNode) {
        if root.childNode(withName: "htEZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPickForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPickForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPickForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZGStone(on root: SCNNode) {
        if root.childNode(withName: "htEZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPickForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofPickForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofPickForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZGBase(on root: SCNNode) {
        if root.childNode(withName: "htEZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofPickForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofPickForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPickForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
