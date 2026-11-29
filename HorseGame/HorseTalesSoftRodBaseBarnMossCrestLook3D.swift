import SceneKit
import UIKit

/// Soft HT SoftRodBaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodBaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJGBlooms(on: root)
        addKJGStems(on: root)
        addKJGLeaves(on: root)
        addKJGBees(on: root)
        addKJGDew(on: root)
        addKJGGrass(on: root)
        addKJGButterfly(on: root)
        addKJGStone(on: root)
        addKJGSoil(on: root)
        addKJGCloth(on: root)
        addKJGBase(on: root)
        addKJGShadow(on: root)
        polishSoftRodBaseBarnMossCrestMaterials(on: root)
    }

    private static func addKJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodBaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJGStems(on root: SCNNode) {
        if root.childNode(withName: "htKJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodBaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodBaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJGBees(on root: SCNNode) {
        if root.childNode(withName: "htKJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodBaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJGDew(on root: SCNNode) {
        if root.childNode(withName: "htKJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodBaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodBaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodBaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJGStone(on root: SCNNode) {
        if root.childNode(withName: "htKJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodBaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodBaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodBaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJGBase(on root: SCNNode) {
        if root.childNode(withName: "htKJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodBaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodBaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodBaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
