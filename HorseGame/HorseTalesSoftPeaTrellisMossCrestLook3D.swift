import SceneKit
import UIKit

/// Soft HT SoftPeaTrellisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeaTrellisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADGBlooms(on: root)
        addADGStems(on: root)
        addADGLeaves(on: root)
        addADGBees(on: root)
        addADGDew(on: root)
        addADGGrass(on: root)
        addADGButterfly(on: root)
        addADGStone(on: root)
        addADGSoil(on: root)
        addADGCloth(on: root)
        addADGBase(on: root)
        addADGShadow(on: root)
        polishSoftPeaTrellisMossCrestMaterials(on: root)
    }

    private static func addADGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeaTrellisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADGStems(on root: SCNNode) {
        if root.childNode(withName: "htADGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeaTrellisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeaTrellisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADGBees(on root: SCNNode) {
        if root.childNode(withName: "htADGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeaTrellisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADGDew(on root: SCNNode) {
        if root.childNode(withName: "htADGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeaTrellisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADGGrass(on root: SCNNode) {
        if root.childNode(withName: "htADGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeaTrellisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeaTrellisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADGStone(on root: SCNNode) {
        if root.childNode(withName: "htADGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeaTrellisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADGSoil(on root: SCNNode) {
        if root.childNode(withName: "htADGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeaTrellisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADGCloth(on root: SCNNode) {
        if root.childNode(withName: "htADGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeaTrellisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADGBase(on root: SCNNode) {
        if root.childNode(withName: "htADGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeaTrellisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADGShadow(on root: SCNNode) {
        if root.childNode(withName: "htADGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeaTrellisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeaTrellisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
