import SceneKit
import UIKit

/// Soft HT SoftCoolingGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolingGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCGBlooms(on: root)
        addBCGStems(on: root)
        addBCGLeaves(on: root)
        addBCGBees(on: root)
        addBCGDew(on: root)
        addBCGGrass(on: root)
        addBCGButterfly(on: root)
        addBCGStone(on: root)
        addBCGSoil(on: root)
        addBCGCloth(on: root)
        addBCGBase(on: root)
        addBCGShadow(on: root)
        polishSoftCoolingGelMossCrestMaterials(on: root)
    }

    private static func addBCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolingGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCGStems(on root: SCNNode) {
        if root.childNode(withName: "htBCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolingGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolingGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCGBees(on root: SCNNode) {
        if root.childNode(withName: "htBCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolingGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCGDew(on root: SCNNode) {
        if root.childNode(withName: "htBCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolingGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolingGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolingGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCGStone(on root: SCNNode) {
        if root.childNode(withName: "htBCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolingGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoolingGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoolingGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCGBase(on root: SCNNode) {
        if root.childNode(withName: "htBCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoolingGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoolingGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolingGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
