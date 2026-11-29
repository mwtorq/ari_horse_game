import SceneKit
import UIKit

/// Soft HT SoftStrapGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNGBlooms(on: root)
        addKNGStems(on: root)
        addKNGLeaves(on: root)
        addKNGBees(on: root)
        addKNGDew(on: root)
        addKNGGrass(on: root)
        addKNGButterfly(on: root)
        addKNGStone(on: root)
        addKNGSoil(on: root)
        addKNGCloth(on: root)
        addKNGBase(on: root)
        addKNGShadow(on: root)
        polishSoftStrapGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNGStems(on root: SCNNode) {
        if root.childNode(withName: "htKNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNGBees(on root: SCNNode) {
        if root.childNode(withName: "htKNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNGDew(on root: SCNNode) {
        if root.childNode(withName: "htKNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNGStone(on root: SCNNode) {
        if root.childNode(withName: "htKNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNGBase(on root: SCNNode) {
        if root.childNode(withName: "htKNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
