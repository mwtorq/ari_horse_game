import SceneKit
import UIKit

/// Soft HT SoftQuarterlineBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterlineBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNEBlooms(on: root)
        addFNEStems(on: root)
        addFNELeaves(on: root)
        addFNEBees(on: root)
        addFNEDew(on: root)
        addFNEGrass(on: root)
        addFNEButterfly(on: root)
        addFNEStone(on: root)
        addFNESoil(on: root)
        addFNECloth(on: root)
        addFNEBase(on: root)
        addFNEShadow(on: root)
        polishSoftQuarterlineBarnMossCrestMaterials(on: root)
    }

    private static func addFNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterlineBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNEStems(on root: SCNNode) {
        if root.childNode(withName: "htFNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterlineBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterlineBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNEBees(on root: SCNNode) {
        if root.childNode(withName: "htFNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterlineBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNEDew(on root: SCNNode) {
        if root.childNode(withName: "htFNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterlineBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterlineBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterlineBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNEStone(on root: SCNNode) {
        if root.childNode(withName: "htFNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterlineBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNESoil(on root: SCNNode) {
        if root.childNode(withName: "htFNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterlineBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNECloth(on root: SCNNode) {
        if root.childNode(withName: "htFNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterlineBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNEBase(on root: SCNNode) {
        if root.childNode(withName: "htFNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterlineBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterlineBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterlineBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
