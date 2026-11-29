import SceneKit
import UIKit

/// Soft HT SoftBreedingHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNGBlooms(on: root)
        addCNGStems(on: root)
        addCNGLeaves(on: root)
        addCNGBees(on: root)
        addCNGDew(on: root)
        addCNGGrass(on: root)
        addCNGButterfly(on: root)
        addCNGStone(on: root)
        addCNGSoil(on: root)
        addCNGCloth(on: root)
        addCNGBase(on: root)
        addCNGShadow(on: root)
        polishSoftBreedingHobbleMossCrestMaterials(on: root)
    }

    private static func addCNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNGStems(on root: SCNNode) {
        if root.childNode(withName: "htCNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNGBees(on root: SCNNode) {
        if root.childNode(withName: "htCNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNGDew(on root: SCNNode) {
        if root.childNode(withName: "htCNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNGStone(on root: SCNNode) {
        if root.childNode(withName: "htCNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNGBase(on root: SCNNode) {
        if root.childNode(withName: "htCNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
