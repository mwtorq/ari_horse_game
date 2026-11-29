import SceneKit
import UIKit

/// Soft HT SoftMortarPestleShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMortarPestleShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBGBlooms(on: root)
        addGBGStems(on: root)
        addGBGLeaves(on: root)
        addGBGBees(on: root)
        addGBGDew(on: root)
        addGBGGrass(on: root)
        addGBGButterfly(on: root)
        addGBGStone(on: root)
        addGBGSoil(on: root)
        addGBGCloth(on: root)
        addGBGBase(on: root)
        addGBGShadow(on: root)
        polishSoftMortarPestleShowMossCrestMaterials(on: root)
    }

    private static func addGBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMortarPestleShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBGStems(on root: SCNNode) {
        if root.childNode(withName: "htGBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMortarPestleShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMortarPestleShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBGBees(on root: SCNNode) {
        if root.childNode(withName: "htGBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMortarPestleShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBGDew(on root: SCNNode) {
        if root.childNode(withName: "htGBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMortarPestleShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMortarPestleShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMortarPestleShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBGStone(on root: SCNNode) {
        if root.childNode(withName: "htGBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMortarPestleShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMortarPestleShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMortarPestleShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBGBase(on root: SCNNode) {
        if root.childNode(withName: "htGBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMortarPestleShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMortarPestleShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMortarPestleShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
