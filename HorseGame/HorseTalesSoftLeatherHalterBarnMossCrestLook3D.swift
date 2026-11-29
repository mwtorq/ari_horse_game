import SceneKit
import UIKit

/// Soft HT SoftLeatherHalterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherHalterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZGBlooms(on: root)
        addFZGStems(on: root)
        addFZGLeaves(on: root)
        addFZGBees(on: root)
        addFZGDew(on: root)
        addFZGGrass(on: root)
        addFZGButterfly(on: root)
        addFZGStone(on: root)
        addFZGSoil(on: root)
        addFZGCloth(on: root)
        addFZGBase(on: root)
        addFZGShadow(on: root)
        polishSoftLeatherHalterBarnMossCrestMaterials(on: root)
    }

    private static func addFZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherHalterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZGStems(on root: SCNNode) {
        if root.childNode(withName: "htFZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherHalterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherHalterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZGBees(on root: SCNNode) {
        if root.childNode(withName: "htFZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherHalterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZGDew(on root: SCNNode) {
        if root.childNode(withName: "htFZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherHalterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherHalterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherHalterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZGStone(on root: SCNNode) {
        if root.childNode(withName: "htFZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherHalterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherHalterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherHalterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZGBase(on root: SCNNode) {
        if root.childNode(withName: "htFZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherHalterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherHalterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherHalterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
