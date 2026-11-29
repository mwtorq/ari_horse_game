import SceneKit
import UIKit

/// Soft HT SoftKiwiPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiwiPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOGBlooms(on: root)
        addBOGStems(on: root)
        addBOGLeaves(on: root)
        addBOGBees(on: root)
        addBOGDew(on: root)
        addBOGGrass(on: root)
        addBOGButterfly(on: root)
        addBOGStone(on: root)
        addBOGSoil(on: root)
        addBOGCloth(on: root)
        addBOGBase(on: root)
        addBOGShadow(on: root)
        polishSoftKiwiPenMossCrestMaterials(on: root)
    }

    private static func addBOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiwiPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOGStems(on root: SCNNode) {
        if root.childNode(withName: "htBOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiwiPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiwiPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOGBees(on root: SCNNode) {
        if root.childNode(withName: "htBOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiwiPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOGDew(on root: SCNNode) {
        if root.childNode(withName: "htBOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiwiPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiwiPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiwiPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOGStone(on root: SCNNode) {
        if root.childNode(withName: "htBOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiwiPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKiwiPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKiwiPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOGBase(on root: SCNNode) {
        if root.childNode(withName: "htBOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKiwiPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKiwiPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiwiPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
