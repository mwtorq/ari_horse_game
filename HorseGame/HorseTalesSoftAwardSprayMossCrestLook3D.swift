import SceneKit
import UIKit

/// Soft HT SoftAwardSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAGBlooms(on: root)
        addJAGStems(on: root)
        addJAGLeaves(on: root)
        addJAGBees(on: root)
        addJAGDew(on: root)
        addJAGGrass(on: root)
        addJAGButterfly(on: root)
        addJAGStone(on: root)
        addJAGSoil(on: root)
        addJAGCloth(on: root)
        addJAGBase(on: root)
        addJAGShadow(on: root)
        polishSoftAwardSprayMossCrestMaterials(on: root)
    }

    private static func addJAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAGStems(on root: SCNNode) {
        if root.childNode(withName: "htJAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAGBees(on root: SCNNode) {
        if root.childNode(withName: "htJAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAGDew(on root: SCNNode) {
        if root.childNode(withName: "htJAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAGStone(on root: SCNNode) {
        if root.childNode(withName: "htJAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAGBase(on root: SCNNode) {
        if root.childNode(withName: "htJAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
