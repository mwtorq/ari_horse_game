import SceneKit
import UIKit

/// Soft HT SoftHelmetClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDGBlooms(on: root)
        addIDGStems(on: root)
        addIDGLeaves(on: root)
        addIDGBees(on: root)
        addIDGDew(on: root)
        addIDGGrass(on: root)
        addIDGButterfly(on: root)
        addIDGStone(on: root)
        addIDGSoil(on: root)
        addIDGCloth(on: root)
        addIDGBase(on: root)
        addIDGShadow(on: root)
        polishSoftHelmetClockBarnMossCrestMaterials(on: root)
    }

    private static func addIDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDGStems(on root: SCNNode) {
        if root.childNode(withName: "htIDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDGBees(on root: SCNNode) {
        if root.childNode(withName: "htIDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDGDew(on root: SCNNode) {
        if root.childNode(withName: "htIDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDGStone(on root: SCNNode) {
        if root.childNode(withName: "htIDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDGBase(on root: SCNNode) {
        if root.childNode(withName: "htIDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
