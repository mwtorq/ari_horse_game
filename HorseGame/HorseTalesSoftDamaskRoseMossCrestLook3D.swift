import SceneKit
import UIKit

/// Soft HT SoftDamaskRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDamaskRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOGBlooms(on: root)
        addAOGStems(on: root)
        addAOGLeaves(on: root)
        addAOGBees(on: root)
        addAOGDew(on: root)
        addAOGGrass(on: root)
        addAOGButterfly(on: root)
        addAOGStone(on: root)
        addAOGSoil(on: root)
        addAOGCloth(on: root)
        addAOGBase(on: root)
        addAOGShadow(on: root)
        polishSoftDamaskRoseMossCrestMaterials(on: root)
    }

    private static func addAOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDamaskRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOGStems(on root: SCNNode) {
        if root.childNode(withName: "htAOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDamaskRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDamaskRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOGBees(on root: SCNNode) {
        if root.childNode(withName: "htAOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDamaskRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOGDew(on root: SCNNode) {
        if root.childNode(withName: "htAOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDamaskRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDamaskRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDamaskRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOGStone(on root: SCNNode) {
        if root.childNode(withName: "htAOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDamaskRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDamaskRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDamaskRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOGBase(on root: SCNNode) {
        if root.childNode(withName: "htAOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDamaskRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDamaskRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDamaskRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
