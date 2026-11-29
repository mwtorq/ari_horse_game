import SceneKit
import UIKit

/// Soft HT SoftCableTiePackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableTiePackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEGBlooms(on: root)
        addEEGStems(on: root)
        addEEGLeaves(on: root)
        addEEGBees(on: root)
        addEEGDew(on: root)
        addEEGGrass(on: root)
        addEEGButterfly(on: root)
        addEEGStone(on: root)
        addEEGSoil(on: root)
        addEEGCloth(on: root)
        addEEGBase(on: root)
        addEEGShadow(on: root)
        polishSoftCableTiePackMossCrestMaterials(on: root)
    }

    private static func addEEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableTiePackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEGStems(on root: SCNNode) {
        if root.childNode(withName: "htEEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableTiePackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableTiePackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEGBees(on root: SCNNode) {
        if root.childNode(withName: "htEEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableTiePackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEGDew(on root: SCNNode) {
        if root.childNode(withName: "htEEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableTiePackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableTiePackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableTiePackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEGStone(on root: SCNNode) {
        if root.childNode(withName: "htEEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableTiePackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableTiePackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableTiePackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEGBase(on root: SCNNode) {
        if root.childNode(withName: "htEEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableTiePackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableTiePackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableTiePackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
