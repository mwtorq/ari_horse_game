import SceneKit
import UIKit

/// Soft HT SoftReinDrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinDrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUGBlooms(on: root)
        addHUGStems(on: root)
        addHUGLeaves(on: root)
        addHUGBees(on: root)
        addHUGDew(on: root)
        addHUGGrass(on: root)
        addHUGButterfly(on: root)
        addHUGStone(on: root)
        addHUGSoil(on: root)
        addHUGCloth(on: root)
        addHUGBase(on: root)
        addHUGShadow(on: root)
        polishSoftReinDrawMossCrestMaterials(on: root)
    }

    private static func addHUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinDrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUGStems(on root: SCNNode) {
        if root.childNode(withName: "htHUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinDrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinDrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUGBees(on root: SCNNode) {
        if root.childNode(withName: "htHUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinDrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUGDew(on root: SCNNode) {
        if root.childNode(withName: "htHUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinDrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinDrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinDrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUGStone(on root: SCNNode) {
        if root.childNode(withName: "htHUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinDrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinDrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinDrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUGBase(on root: SCNNode) {
        if root.childNode(withName: "htHUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinDrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinDrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinDrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
