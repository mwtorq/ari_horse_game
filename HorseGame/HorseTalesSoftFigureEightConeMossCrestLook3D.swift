import SceneKit
import UIKit

/// Soft HT SoftFigureEightConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigureEightConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZGBlooms(on: root)
        addAZGStems(on: root)
        addAZGLeaves(on: root)
        addAZGBees(on: root)
        addAZGDew(on: root)
        addAZGGrass(on: root)
        addAZGButterfly(on: root)
        addAZGStone(on: root)
        addAZGSoil(on: root)
        addAZGCloth(on: root)
        addAZGBase(on: root)
        addAZGShadow(on: root)
        polishSoftFigureEightConeMossCrestMaterials(on: root)
    }

    private static func addAZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigureEightConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZGStems(on root: SCNNode) {
        if root.childNode(withName: "htAZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigureEightConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigureEightConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZGBees(on root: SCNNode) {
        if root.childNode(withName: "htAZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigureEightConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZGDew(on root: SCNNode) {
        if root.childNode(withName: "htAZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigureEightConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigureEightConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigureEightConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZGStone(on root: SCNNode) {
        if root.childNode(withName: "htAZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigureEightConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFigureEightConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFigureEightConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZGBase(on root: SCNNode) {
        if root.childNode(withName: "htAZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFigureEightConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFigureEightConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigureEightConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
