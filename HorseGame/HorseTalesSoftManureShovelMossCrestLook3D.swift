import SceneKit
import UIKit

/// Soft HT SoftManureShovelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureShovelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYGBlooms(on: root)
        addGYGStems(on: root)
        addGYGLeaves(on: root)
        addGYGBees(on: root)
        addGYGDew(on: root)
        addGYGGrass(on: root)
        addGYGButterfly(on: root)
        addGYGStone(on: root)
        addGYGSoil(on: root)
        addGYGCloth(on: root)
        addGYGBase(on: root)
        addGYGShadow(on: root)
        polishSoftManureShovelMossCrestMaterials(on: root)
    }

    private static func addGYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureShovelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYGStems(on root: SCNNode) {
        if root.childNode(withName: "htGYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureShovelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureShovelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYGBees(on root: SCNNode) {
        if root.childNode(withName: "htGYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureShovelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYGDew(on root: SCNNode) {
        if root.childNode(withName: "htGYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureShovelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureShovelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureShovelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYGStone(on root: SCNNode) {
        if root.childNode(withName: "htGYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureShovelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureShovelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureShovelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYGBase(on root: SCNNode) {
        if root.childNode(withName: "htGYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureShovelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureShovelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureShovelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
