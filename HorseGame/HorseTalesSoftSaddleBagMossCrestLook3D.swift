import SceneKit
import UIKit

/// Soft HT SoftSaddleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYGBlooms(on: root)
        addAYGStems(on: root)
        addAYGLeaves(on: root)
        addAYGBees(on: root)
        addAYGDew(on: root)
        addAYGGrass(on: root)
        addAYGButterfly(on: root)
        addAYGStone(on: root)
        addAYGSoil(on: root)
        addAYGCloth(on: root)
        addAYGBase(on: root)
        addAYGShadow(on: root)
        polishSoftSaddleBagMossCrestMaterials(on: root)
    }

    private static func addAYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYGStems(on root: SCNNode) {
        if root.childNode(withName: "htAYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYGBees(on root: SCNNode) {
        if root.childNode(withName: "htAYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYGDew(on root: SCNNode) {
        if root.childNode(withName: "htAYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYGStone(on root: SCNNode) {
        if root.childNode(withName: "htAYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYGBase(on root: SCNNode) {
        if root.childNode(withName: "htAYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
