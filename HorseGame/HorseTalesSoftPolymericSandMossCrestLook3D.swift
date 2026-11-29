import SceneKit
import UIKit

/// Soft HT SoftPolymericSandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolymericSandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOGBlooms(on: root)
        addDOGStems(on: root)
        addDOGLeaves(on: root)
        addDOGBees(on: root)
        addDOGDew(on: root)
        addDOGGrass(on: root)
        addDOGButterfly(on: root)
        addDOGStone(on: root)
        addDOGSoil(on: root)
        addDOGCloth(on: root)
        addDOGBase(on: root)
        addDOGShadow(on: root)
        polishSoftPolymericSandMossCrestMaterials(on: root)
    }

    private static func addDOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolymericSandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOGStems(on root: SCNNode) {
        if root.childNode(withName: "htDOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolymericSandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolymericSandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOGBees(on root: SCNNode) {
        if root.childNode(withName: "htDOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolymericSandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOGDew(on root: SCNNode) {
        if root.childNode(withName: "htDOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolymericSandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolymericSandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolymericSandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOGStone(on root: SCNNode) {
        if root.childNode(withName: "htDOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolymericSandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolymericSandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolymericSandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOGBase(on root: SCNNode) {
        if root.childNode(withName: "htDOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolymericSandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolymericSandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolymericSandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
