import SceneKit
import UIKit

/// Soft HT SoftSunscreenTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunscreenTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTGBlooms(on: root)
        addDTGStems(on: root)
        addDTGLeaves(on: root)
        addDTGBees(on: root)
        addDTGDew(on: root)
        addDTGGrass(on: root)
        addDTGButterfly(on: root)
        addDTGStone(on: root)
        addDTGSoil(on: root)
        addDTGCloth(on: root)
        addDTGBase(on: root)
        addDTGShadow(on: root)
        polishSoftSunscreenTubeMossCrestMaterials(on: root)
    }

    private static func addDTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunscreenTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTGStems(on root: SCNNode) {
        if root.childNode(withName: "htDTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunscreenTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunscreenTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTGBees(on root: SCNNode) {
        if root.childNode(withName: "htDTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunscreenTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTGDew(on root: SCNNode) {
        if root.childNode(withName: "htDTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunscreenTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunscreenTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunscreenTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTGStone(on root: SCNNode) {
        if root.childNode(withName: "htDTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunscreenTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTGBase(on root: SCNNode) {
        if root.childNode(withName: "htDTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunscreenTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
