import SceneKit
import UIKit

/// Soft HT SoftCrownPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHEBlooms(on: root)
        addJHEStems(on: root)
        addJHELeaves(on: root)
        addJHEBees(on: root)
        addJHEDew(on: root)
        addJHEGrass(on: root)
        addJHEButterfly(on: root)
        addJHEStone(on: root)
        addJHESoil(on: root)
        addJHECloth(on: root)
        addJHEBase(on: root)
        addJHEShadow(on: root)
        polishSoftCrownPinBarnMossCrestMaterials(on: root)
    }

    private static func addJHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHEStems(on root: SCNNode) {
        if root.childNode(withName: "htJHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHEBees(on root: SCNNode) {
        if root.childNode(withName: "htJHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHEDew(on root: SCNNode) {
        if root.childNode(withName: "htJHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHEStone(on root: SCNNode) {
        if root.childNode(withName: "htJHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHESoil(on root: SCNNode) {
        if root.childNode(withName: "htJHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHECloth(on root: SCNNode) {
        if root.childNode(withName: "htJHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHEBase(on root: SCNNode) {
        if root.childNode(withName: "htJHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
