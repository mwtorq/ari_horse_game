import SceneKit
import UIKit

/// Soft HT SoftAirHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELGBlooms(on: root)
        addELGStems(on: root)
        addELGLeaves(on: root)
        addELGBees(on: root)
        addELGDew(on: root)
        addELGGrass(on: root)
        addELGButterfly(on: root)
        addELGStone(on: root)
        addELGSoil(on: root)
        addELGCloth(on: root)
        addELGBase(on: root)
        addELGShadow(on: root)
        polishSoftAirHammerMossCrestMaterials(on: root)
    }

    private static func addELGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELGStems(on root: SCNNode) {
        if root.childNode(withName: "htELGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELGBees(on root: SCNNode) {
        if root.childNode(withName: "htELGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELGDew(on root: SCNNode) {
        if root.childNode(withName: "htELGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELGGrass(on root: SCNNode) {
        if root.childNode(withName: "htELGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELGStone(on root: SCNNode) {
        if root.childNode(withName: "htELGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELGSoil(on root: SCNNode) {
        if root.childNode(withName: "htELGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELGCloth(on root: SCNNode) {
        if root.childNode(withName: "htELGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELGBase(on root: SCNNode) {
        if root.childNode(withName: "htELGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELGShadow(on root: SCNNode) {
        if root.childNode(withName: "htELGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
