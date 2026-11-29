import SceneKit
import UIKit

/// Soft HT SoftScrollWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJGBlooms(on: root)
        addJJGStems(on: root)
        addJJGLeaves(on: root)
        addJJGBees(on: root)
        addJJGDew(on: root)
        addJJGGrass(on: root)
        addJJGButterfly(on: root)
        addJJGStone(on: root)
        addJJGSoil(on: root)
        addJJGCloth(on: root)
        addJJGBase(on: root)
        addJJGShadow(on: root)
        polishSoftScrollWashBarnMossCrestMaterials(on: root)
    }

    private static func addJJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJGStems(on root: SCNNode) {
        if root.childNode(withName: "htJJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJGBees(on root: SCNNode) {
        if root.childNode(withName: "htJJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJGDew(on root: SCNNode) {
        if root.childNode(withName: "htJJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJGStone(on root: SCNNode) {
        if root.childNode(withName: "htJJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJGBase(on root: SCNNode) {
        if root.childNode(withName: "htJJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
