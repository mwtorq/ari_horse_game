import SceneKit
import UIKit

/// Soft HT SoftReinsRubberRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsRubberRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMEBlooms(on: root)
        addGMEStems(on: root)
        addGMELeaves(on: root)
        addGMEBees(on: root)
        addGMEDew(on: root)
        addGMEGrass(on: root)
        addGMEButterfly(on: root)
        addGMEStone(on: root)
        addGMESoil(on: root)
        addGMECloth(on: root)
        addGMEBase(on: root)
        addGMEShadow(on: root)
        polishSoftReinsRubberRaceMossCrestMaterials(on: root)
    }

    private static func addGMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsRubberRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMEStems(on root: SCNNode) {
        if root.childNode(withName: "htGMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsRubberRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsRubberRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMEBees(on root: SCNNode) {
        if root.childNode(withName: "htGMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsRubberRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMEDew(on root: SCNNode) {
        if root.childNode(withName: "htGMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsRubberRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsRubberRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsRubberRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMEStone(on root: SCNNode) {
        if root.childNode(withName: "htGMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsRubberRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMESoil(on root: SCNNode) {
        if root.childNode(withName: "htGMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsRubberRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMECloth(on root: SCNNode) {
        if root.childNode(withName: "htGMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsRubberRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMEBase(on root: SCNNode) {
        if root.childNode(withName: "htGMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsRubberRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsRubberRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsRubberRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
