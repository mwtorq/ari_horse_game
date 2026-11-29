import SceneKit
import UIKit

/// Soft HT SoftTherapyPadShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTherapyPadShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAGBlooms(on: root)
        addGAGStems(on: root)
        addGAGLeaves(on: root)
        addGAGBees(on: root)
        addGAGDew(on: root)
        addGAGGrass(on: root)
        addGAGButterfly(on: root)
        addGAGStone(on: root)
        addGAGSoil(on: root)
        addGAGCloth(on: root)
        addGAGBase(on: root)
        addGAGShadow(on: root)
        polishSoftTherapyPadShowMossCrestMaterials(on: root)
    }

    private static func addGAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTherapyPadShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAGStems(on root: SCNNode) {
        if root.childNode(withName: "htGAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTherapyPadShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTherapyPadShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAGBees(on root: SCNNode) {
        if root.childNode(withName: "htGAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTherapyPadShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAGDew(on root: SCNNode) {
        if root.childNode(withName: "htGAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTherapyPadShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTherapyPadShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTherapyPadShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAGStone(on root: SCNNode) {
        if root.childNode(withName: "htGAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTherapyPadShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTherapyPadShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTherapyPadShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAGBase(on root: SCNNode) {
        if root.childNode(withName: "htGAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTherapyPadShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTherapyPadShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTherapyPadShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
