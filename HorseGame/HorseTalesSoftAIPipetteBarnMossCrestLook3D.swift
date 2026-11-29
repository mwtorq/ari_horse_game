import SceneKit
import UIKit

/// Soft HT SoftAIPipetteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAIPipetteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFGBlooms(on: root)
        addGFGStems(on: root)
        addGFGLeaves(on: root)
        addGFGBees(on: root)
        addGFGDew(on: root)
        addGFGGrass(on: root)
        addGFGButterfly(on: root)
        addGFGStone(on: root)
        addGFGSoil(on: root)
        addGFGCloth(on: root)
        addGFGBase(on: root)
        addGFGShadow(on: root)
        polishSoftAIPipetteBarnMossCrestMaterials(on: root)
    }

    private static func addGFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAIPipetteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFGStems(on root: SCNNode) {
        if root.childNode(withName: "htGFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAIPipetteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAIPipetteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFGBees(on root: SCNNode) {
        if root.childNode(withName: "htGFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAIPipetteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFGDew(on root: SCNNode) {
        if root.childNode(withName: "htGFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAIPipetteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAIPipetteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAIPipetteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFGStone(on root: SCNNode) {
        if root.childNode(withName: "htGFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAIPipetteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAIPipetteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAIPipetteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFGBase(on root: SCNNode) {
        if root.childNode(withName: "htGFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAIPipetteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAIPipetteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAIPipetteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
