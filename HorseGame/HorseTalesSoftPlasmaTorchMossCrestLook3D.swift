import SceneKit
import UIKit

/// Soft HT SoftPlasmaTorchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasmaTorchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJGBlooms(on: root)
        addEJGStems(on: root)
        addEJGLeaves(on: root)
        addEJGBees(on: root)
        addEJGDew(on: root)
        addEJGGrass(on: root)
        addEJGButterfly(on: root)
        addEJGStone(on: root)
        addEJGSoil(on: root)
        addEJGCloth(on: root)
        addEJGBase(on: root)
        addEJGShadow(on: root)
        polishSoftPlasmaTorchMossCrestMaterials(on: root)
    }

    private static func addEJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasmaTorchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJGStems(on root: SCNNode) {
        if root.childNode(withName: "htEJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasmaTorchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasmaTorchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJGBees(on root: SCNNode) {
        if root.childNode(withName: "htEJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasmaTorchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJGDew(on root: SCNNode) {
        if root.childNode(withName: "htEJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasmaTorchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasmaTorchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasmaTorchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJGStone(on root: SCNNode) {
        if root.childNode(withName: "htEJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasmaTorchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasmaTorchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasmaTorchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJGBase(on root: SCNNode) {
        if root.childNode(withName: "htEJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasmaTorchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasmaTorchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasmaTorchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
