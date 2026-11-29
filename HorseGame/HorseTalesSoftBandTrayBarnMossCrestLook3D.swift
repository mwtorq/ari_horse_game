import SceneKit
import UIKit

/// Soft HT SoftBandTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNEBlooms(on: root)
        addKNEStems(on: root)
        addKNELeaves(on: root)
        addKNEBees(on: root)
        addKNEDew(on: root)
        addKNEGrass(on: root)
        addKNEButterfly(on: root)
        addKNEStone(on: root)
        addKNESoil(on: root)
        addKNECloth(on: root)
        addKNEBase(on: root)
        addKNEShadow(on: root)
        polishSoftBandTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNEStems(on root: SCNNode) {
        if root.childNode(withName: "htKNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNEBees(on root: SCNNode) {
        if root.childNode(withName: "htKNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNEDew(on root: SCNNode) {
        if root.childNode(withName: "htKNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNEStone(on root: SCNNode) {
        if root.childNode(withName: "htKNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNESoil(on root: SCNNode) {
        if root.childNode(withName: "htKNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNECloth(on root: SCNNode) {
        if root.childNode(withName: "htKNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNEBase(on root: SCNNode) {
        if root.childNode(withName: "htKNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
