import SceneKit
import UIKit

/// Soft HT SoftWaterClampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterClampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXGBlooms(on: root)
        addGXGStems(on: root)
        addGXGLeaves(on: root)
        addGXGBees(on: root)
        addGXGDew(on: root)
        addGXGGrass(on: root)
        addGXGButterfly(on: root)
        addGXGStone(on: root)
        addGXGSoil(on: root)
        addGXGCloth(on: root)
        addGXGBase(on: root)
        addGXGShadow(on: root)
        polishSoftWaterClampBarnMossCrestMaterials(on: root)
    }

    private static func addGXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterClampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXGStems(on root: SCNNode) {
        if root.childNode(withName: "htGXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterClampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterClampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXGBees(on root: SCNNode) {
        if root.childNode(withName: "htGXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterClampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXGDew(on root: SCNNode) {
        if root.childNode(withName: "htGXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterClampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterClampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterClampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXGStone(on root: SCNNode) {
        if root.childNode(withName: "htGXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterClampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterClampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterClampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXGBase(on root: SCNNode) {
        if root.childNode(withName: "htGXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterClampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterClampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterClampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
