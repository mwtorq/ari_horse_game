import SceneKit
import UIKit

/// Soft HT SoftCoffeeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoffeeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGGBlooms(on: root)
        addAGGStems(on: root)
        addAGGLeaves(on: root)
        addAGGBees(on: root)
        addAGGDew(on: root)
        addAGGGrass(on: root)
        addAGGButterfly(on: root)
        addAGGStone(on: root)
        addAGGSoil(on: root)
        addAGGCloth(on: root)
        addAGGBase(on: root)
        addAGGShadow(on: root)
        polishSoftCoffeeRowMossCrestMaterials(on: root)
    }

    private static func addAGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoffeeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGGStems(on root: SCNNode) {
        if root.childNode(withName: "htAGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoffeeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoffeeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGGBees(on root: SCNNode) {
        if root.childNode(withName: "htAGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoffeeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGGDew(on root: SCNNode) {
        if root.childNode(withName: "htAGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoffeeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoffeeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoffeeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGGStone(on root: SCNNode) {
        if root.childNode(withName: "htAGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoffeeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGGBase(on root: SCNNode) {
        if root.childNode(withName: "htAGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoffeeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
