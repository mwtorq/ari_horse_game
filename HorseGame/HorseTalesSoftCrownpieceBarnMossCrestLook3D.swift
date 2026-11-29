import SceneKit
import UIKit

/// Soft HT SoftCrownpieceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownpieceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKGBlooms(on: root)
        addFKGStems(on: root)
        addFKGLeaves(on: root)
        addFKGBees(on: root)
        addFKGDew(on: root)
        addFKGGrass(on: root)
        addFKGButterfly(on: root)
        addFKGStone(on: root)
        addFKGSoil(on: root)
        addFKGCloth(on: root)
        addFKGBase(on: root)
        addFKGShadow(on: root)
        polishSoftCrownpieceBarnMossCrestMaterials(on: root)
    }

    private static func addFKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownpieceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKGStems(on root: SCNNode) {
        if root.childNode(withName: "htFKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownpieceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownpieceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKGBees(on root: SCNNode) {
        if root.childNode(withName: "htFKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownpieceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKGDew(on root: SCNNode) {
        if root.childNode(withName: "htFKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownpieceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownpieceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownpieceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKGStone(on root: SCNNode) {
        if root.childNode(withName: "htFKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownpieceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownpieceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownpieceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKGBase(on root: SCNNode) {
        if root.childNode(withName: "htFKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownpieceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownpieceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownpieceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
