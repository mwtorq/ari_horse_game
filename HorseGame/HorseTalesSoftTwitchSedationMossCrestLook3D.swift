import SceneKit
import UIKit

/// Soft HT SoftTwitchSedationMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwitchSedationMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHGBlooms(on: root)
        addGHGStems(on: root)
        addGHGLeaves(on: root)
        addGHGBees(on: root)
        addGHGDew(on: root)
        addGHGGrass(on: root)
        addGHGButterfly(on: root)
        addGHGStone(on: root)
        addGHGSoil(on: root)
        addGHGCloth(on: root)
        addGHGBase(on: root)
        addGHGShadow(on: root)
        polishSoftTwitchSedationMossCrestMaterials(on: root)
    }

    private static func addGHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwitchSedationMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHGStems(on root: SCNNode) {
        if root.childNode(withName: "htGHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwitchSedationMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwitchSedationMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHGBees(on root: SCNNode) {
        if root.childNode(withName: "htGHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwitchSedationMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHGDew(on root: SCNNode) {
        if root.childNode(withName: "htGHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwitchSedationMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwitchSedationMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwitchSedationMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHGStone(on root: SCNNode) {
        if root.childNode(withName: "htGHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwitchSedationMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTwitchSedationMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTwitchSedationMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHGBase(on root: SCNNode) {
        if root.childNode(withName: "htGHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTwitchSedationMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTwitchSedationMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwitchSedationMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
