import SceneKit
import UIKit

/// Soft HT SoftLidFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAGBlooms(on: root)
        addKAGStems(on: root)
        addKAGLeaves(on: root)
        addKAGBees(on: root)
        addKAGDew(on: root)
        addKAGGrass(on: root)
        addKAGButterfly(on: root)
        addKAGStone(on: root)
        addKAGSoil(on: root)
        addKAGCloth(on: root)
        addKAGBase(on: root)
        addKAGShadow(on: root)
        polishSoftLidFitBarnMossCrestMaterials(on: root)
    }

    private static func addKAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAGStems(on root: SCNNode) {
        if root.childNode(withName: "htKAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAGBees(on root: SCNNode) {
        if root.childNode(withName: "htKAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAGDew(on root: SCNNode) {
        if root.childNode(withName: "htKAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAGStone(on root: SCNNode) {
        if root.childNode(withName: "htKAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAGBase(on root: SCNNode) {
        if root.childNode(withName: "htKAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
