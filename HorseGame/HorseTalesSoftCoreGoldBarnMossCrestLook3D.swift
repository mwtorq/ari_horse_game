import SceneKit
import UIKit

/// Soft HT SoftCoreGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXGBlooms(on: root)
        addJXGStems(on: root)
        addJXGLeaves(on: root)
        addJXGBees(on: root)
        addJXGDew(on: root)
        addJXGGrass(on: root)
        addJXGButterfly(on: root)
        addJXGStone(on: root)
        addJXGSoil(on: root)
        addJXGCloth(on: root)
        addJXGBase(on: root)
        addJXGShadow(on: root)
        polishSoftCoreGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXGStems(on root: SCNNode) {
        if root.childNode(withName: "htJXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXGBees(on root: SCNNode) {
        if root.childNode(withName: "htJXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXGDew(on root: SCNNode) {
        if root.childNode(withName: "htJXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXGStone(on root: SCNNode) {
        if root.childNode(withName: "htJXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXGBase(on root: SCNNode) {
        if root.childNode(withName: "htJXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
