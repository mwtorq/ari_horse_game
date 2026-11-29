import SceneKit
import UIKit

/// Soft HT SoftTimerBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimerBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVGBlooms(on: root)
        addDVGStems(on: root)
        addDVGLeaves(on: root)
        addDVGBees(on: root)
        addDVGDew(on: root)
        addDVGGrass(on: root)
        addDVGButterfly(on: root)
        addDVGStone(on: root)
        addDVGSoil(on: root)
        addDVGCloth(on: root)
        addDVGBase(on: root)
        addDVGShadow(on: root)
        polishSoftTimerBellMossCrestMaterials(on: root)
    }

    private static func addDVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimerBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVGStems(on root: SCNNode) {
        if root.childNode(withName: "htDVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimerBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimerBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVGBees(on root: SCNNode) {
        if root.childNode(withName: "htDVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimerBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVGDew(on root: SCNNode) {
        if root.childNode(withName: "htDVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimerBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimerBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimerBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVGStone(on root: SCNNode) {
        if root.childNode(withName: "htDVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimerBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVGBase(on root: SCNNode) {
        if root.childNode(withName: "htDVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimerBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
