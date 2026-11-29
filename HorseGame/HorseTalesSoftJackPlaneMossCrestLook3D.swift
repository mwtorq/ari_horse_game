import SceneKit
import UIKit

/// Soft HT SoftJackPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJackPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCGBlooms(on: root)
        addDCGStems(on: root)
        addDCGLeaves(on: root)
        addDCGBees(on: root)
        addDCGDew(on: root)
        addDCGGrass(on: root)
        addDCGButterfly(on: root)
        addDCGStone(on: root)
        addDCGSoil(on: root)
        addDCGCloth(on: root)
        addDCGBase(on: root)
        addDCGShadow(on: root)
        polishSoftJackPlaneMossCrestMaterials(on: root)
    }

    private static func addDCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJackPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCGStems(on root: SCNNode) {
        if root.childNode(withName: "htDCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJackPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJackPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCGBees(on root: SCNNode) {
        if root.childNode(withName: "htDCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJackPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCGDew(on root: SCNNode) {
        if root.childNode(withName: "htDCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJackPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJackPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJackPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCGStone(on root: SCNNode) {
        if root.childNode(withName: "htDCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJackPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCGBase(on root: SCNNode) {
        if root.childNode(withName: "htDCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJackPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
