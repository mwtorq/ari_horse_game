import SceneKit
import UIKit

/// Soft HT SoftWoodDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUGBlooms(on: root)
        addEUGStems(on: root)
        addEUGLeaves(on: root)
        addEUGBees(on: root)
        addEUGDew(on: root)
        addEUGGrass(on: root)
        addEUGButterfly(on: root)
        addEUGStone(on: root)
        addEUGSoil(on: root)
        addEUGCloth(on: root)
        addEUGBase(on: root)
        addEUGShadow(on: root)
        polishSoftWoodDollyMossCrestMaterials(on: root)
    }

    private static func addEUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUGStems(on root: SCNNode) {
        if root.childNode(withName: "htEUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUGBees(on root: SCNNode) {
        if root.childNode(withName: "htEUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUGDew(on root: SCNNode) {
        if root.childNode(withName: "htEUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUGStone(on root: SCNNode) {
        if root.childNode(withName: "htEUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUGBase(on root: SCNNode) {
        if root.childNode(withName: "htEUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
