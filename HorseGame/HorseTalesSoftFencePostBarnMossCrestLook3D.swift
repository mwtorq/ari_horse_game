import SceneKit
import UIKit

/// Soft HT SoftFencePostBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencePostBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVGBlooms(on: root)
        addGVGStems(on: root)
        addGVGLeaves(on: root)
        addGVGBees(on: root)
        addGVGDew(on: root)
        addGVGGrass(on: root)
        addGVGButterfly(on: root)
        addGVGStone(on: root)
        addGVGSoil(on: root)
        addGVGCloth(on: root)
        addGVGBase(on: root)
        addGVGShadow(on: root)
        polishSoftFencePostBarnMossCrestMaterials(on: root)
    }

    private static func addGVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencePostBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVGStems(on root: SCNNode) {
        if root.childNode(withName: "htGVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencePostBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencePostBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVGBees(on root: SCNNode) {
        if root.childNode(withName: "htGVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencePostBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVGDew(on root: SCNNode) {
        if root.childNode(withName: "htGVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencePostBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencePostBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencePostBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVGStone(on root: SCNNode) {
        if root.childNode(withName: "htGVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencePostBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFencePostBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFencePostBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVGBase(on root: SCNNode) {
        if root.childNode(withName: "htGVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFencePostBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFencePostBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencePostBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
