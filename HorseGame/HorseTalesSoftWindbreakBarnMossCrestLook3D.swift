import SceneKit
import UIKit

/// Soft HT SoftWindbreakBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindbreakBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYGBlooms(on: root)
        addFYGStems(on: root)
        addFYGLeaves(on: root)
        addFYGBees(on: root)
        addFYGDew(on: root)
        addFYGGrass(on: root)
        addFYGButterfly(on: root)
        addFYGStone(on: root)
        addFYGSoil(on: root)
        addFYGCloth(on: root)
        addFYGBase(on: root)
        addFYGShadow(on: root)
        polishSoftWindbreakBarnMossCrestMaterials(on: root)
    }

    private static func addFYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindbreakBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYGStems(on root: SCNNode) {
        if root.childNode(withName: "htFYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindbreakBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindbreakBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYGBees(on root: SCNNode) {
        if root.childNode(withName: "htFYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindbreakBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYGDew(on root: SCNNode) {
        if root.childNode(withName: "htFYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindbreakBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindbreakBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindbreakBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYGStone(on root: SCNNode) {
        if root.childNode(withName: "htFYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindbreakBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindbreakBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindbreakBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYGBase(on root: SCNNode) {
        if root.childNode(withName: "htFYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindbreakBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindbreakBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindbreakBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
