import SceneKit
import UIKit

/// Soft HT SoftFarrierOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNGBlooms(on: root)
        addHNGStems(on: root)
        addHNGLeaves(on: root)
        addHNGBees(on: root)
        addHNGDew(on: root)
        addHNGGrass(on: root)
        addHNGButterfly(on: root)
        addHNGStone(on: root)
        addHNGSoil(on: root)
        addHNGCloth(on: root)
        addHNGBase(on: root)
        addHNGShadow(on: root)
        polishSoftFarrierOilMossCrestMaterials(on: root)
    }

    private static func addHNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNGStems(on root: SCNNode) {
        if root.childNode(withName: "htHNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNGBees(on root: SCNNode) {
        if root.childNode(withName: "htHNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNGDew(on root: SCNNode) {
        if root.childNode(withName: "htHNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNGStone(on root: SCNNode) {
        if root.childNode(withName: "htHNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNGBase(on root: SCNNode) {
        if root.childNode(withName: "htHNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
