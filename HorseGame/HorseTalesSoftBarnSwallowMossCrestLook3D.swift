import SceneKit
import UIKit

/// Soft HT SoftBarnSwallowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnSwallowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGGBlooms(on: root)
        addBGGStems(on: root)
        addBGGLeaves(on: root)
        addBGGBees(on: root)
        addBGGDew(on: root)
        addBGGGrass(on: root)
        addBGGButterfly(on: root)
        addBGGStone(on: root)
        addBGGSoil(on: root)
        addBGGCloth(on: root)
        addBGGBase(on: root)
        addBGGShadow(on: root)
        polishSoftBarnSwallowMossCrestMaterials(on: root)
    }

    private static func addBGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnSwallowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGGStems(on root: SCNNode) {
        if root.childNode(withName: "htBGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnSwallowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnSwallowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGGBees(on root: SCNNode) {
        if root.childNode(withName: "htBGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnSwallowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGGDew(on root: SCNNode) {
        if root.childNode(withName: "htBGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnSwallowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnSwallowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnSwallowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGGStone(on root: SCNNode) {
        if root.childNode(withName: "htBGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnSwallowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnSwallowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnSwallowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGGBase(on root: SCNNode) {
        if root.childNode(withName: "htBGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnSwallowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnSwallowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnSwallowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
