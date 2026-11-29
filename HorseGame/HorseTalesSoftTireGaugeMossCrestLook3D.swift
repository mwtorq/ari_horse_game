import SceneKit
import UIKit

/// Soft HT SoftTireGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTireGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECGBlooms(on: root)
        addECGStems(on: root)
        addECGLeaves(on: root)
        addECGBees(on: root)
        addECGDew(on: root)
        addECGGrass(on: root)
        addECGButterfly(on: root)
        addECGStone(on: root)
        addECGSoil(on: root)
        addECGCloth(on: root)
        addECGBase(on: root)
        addECGShadow(on: root)
        polishSoftTireGaugeMossCrestMaterials(on: root)
    }

    private static func addECGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTireGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECGStems(on root: SCNNode) {
        if root.childNode(withName: "htECGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTireGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTireGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECGBees(on root: SCNNode) {
        if root.childNode(withName: "htECGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTireGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECGDew(on root: SCNNode) {
        if root.childNode(withName: "htECGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTireGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECGGrass(on root: SCNNode) {
        if root.childNode(withName: "htECGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTireGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTireGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECGStone(on root: SCNNode) {
        if root.childNode(withName: "htECGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTireGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECGSoil(on root: SCNNode) {
        if root.childNode(withName: "htECGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTireGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECGCloth(on root: SCNNode) {
        if root.childNode(withName: "htECGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTireGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECGBase(on root: SCNNode) {
        if root.childNode(withName: "htECGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTireGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECGShadow(on root: SCNNode) {
        if root.childNode(withName: "htECGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTireGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTireGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
