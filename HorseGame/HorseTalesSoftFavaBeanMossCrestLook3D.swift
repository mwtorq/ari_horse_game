import SceneKit
import UIKit

/// Soft HT SoftFavaBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFavaBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACGBlooms(on: root)
        addACGStems(on: root)
        addACGLeaves(on: root)
        addACGBees(on: root)
        addACGDew(on: root)
        addACGGrass(on: root)
        addACGButterfly(on: root)
        addACGStone(on: root)
        addACGSoil(on: root)
        addACGCloth(on: root)
        addACGBase(on: root)
        addACGShadow(on: root)
        polishSoftFavaBeanMossCrestMaterials(on: root)
    }

    private static func addACGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFavaBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACGStems(on root: SCNNode) {
        if root.childNode(withName: "htACGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFavaBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFavaBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACGBees(on root: SCNNode) {
        if root.childNode(withName: "htACGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFavaBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACGDew(on root: SCNNode) {
        if root.childNode(withName: "htACGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFavaBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACGGrass(on root: SCNNode) {
        if root.childNode(withName: "htACGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFavaBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFavaBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACGStone(on root: SCNNode) {
        if root.childNode(withName: "htACGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFavaBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACGSoil(on root: SCNNode) {
        if root.childNode(withName: "htACGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACGCloth(on root: SCNNode) {
        if root.childNode(withName: "htACGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACGBase(on root: SCNNode) {
        if root.childNode(withName: "htACGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACGShadow(on root: SCNNode) {
        if root.childNode(withName: "htACGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFavaBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
