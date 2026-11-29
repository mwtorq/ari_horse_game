import SceneKit
import UIKit

/// Soft HT SoftBannerTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUGBlooms(on: root)
        addIUGStems(on: root)
        addIUGLeaves(on: root)
        addIUGBees(on: root)
        addIUGDew(on: root)
        addIUGGrass(on: root)
        addIUGButterfly(on: root)
        addIUGStone(on: root)
        addIUGSoil(on: root)
        addIUGCloth(on: root)
        addIUGBase(on: root)
        addIUGShadow(on: root)
        polishSoftBannerTagBarnMossCrestMaterials(on: root)
    }

    private static func addIUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUGStems(on root: SCNNode) {
        if root.childNode(withName: "htIUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUGBees(on root: SCNNode) {
        if root.childNode(withName: "htIUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUGDew(on root: SCNNode) {
        if root.childNode(withName: "htIUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUGStone(on root: SCNNode) {
        if root.childNode(withName: "htIUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUGBase(on root: SCNNode) {
        if root.childNode(withName: "htIUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
