import SceneKit
import UIKit

/// Soft HT SoftStarSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQGBlooms(on: root)
        addJQGStems(on: root)
        addJQGLeaves(on: root)
        addJQGBees(on: root)
        addJQGDew(on: root)
        addJQGGrass(on: root)
        addJQGButterfly(on: root)
        addJQGStone(on: root)
        addJQGSoil(on: root)
        addJQGCloth(on: root)
        addJQGBase(on: root)
        addJQGShadow(on: root)
        polishSoftStarSprayMossCrestMaterials(on: root)
    }

    private static func addJQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQGStems(on root: SCNNode) {
        if root.childNode(withName: "htJQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQGBees(on root: SCNNode) {
        if root.childNode(withName: "htJQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQGDew(on root: SCNNode) {
        if root.childNode(withName: "htJQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQGStone(on root: SCNNode) {
        if root.childNode(withName: "htJQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQGBase(on root: SCNNode) {
        if root.childNode(withName: "htJQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
