import SceneKit
import UIKit

/// Soft HT SoftExerciseBandageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExerciseBandageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUGBlooms(on: root)
        addAUGStems(on: root)
        addAUGLeaves(on: root)
        addAUGBees(on: root)
        addAUGDew(on: root)
        addAUGGrass(on: root)
        addAUGButterfly(on: root)
        addAUGStone(on: root)
        addAUGSoil(on: root)
        addAUGCloth(on: root)
        addAUGBase(on: root)
        addAUGShadow(on: root)
        polishSoftExerciseBandageMossCrestMaterials(on: root)
    }

    private static func addAUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softExerciseBandageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUGStems(on root: SCNNode) {
        if root.childNode(withName: "htAUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softExerciseBandageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softExerciseBandageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUGBees(on root: SCNNode) {
        if root.childNode(withName: "htAUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softExerciseBandageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUGDew(on root: SCNNode) {
        if root.childNode(withName: "htAUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softExerciseBandageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softExerciseBandageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softExerciseBandageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUGStone(on root: SCNNode) {
        if root.childNode(withName: "htAUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softExerciseBandageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softExerciseBandageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softExerciseBandageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUGBase(on root: SCNNode) {
        if root.childNode(withName: "htAUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softExerciseBandageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softExerciseBandageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExerciseBandageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
