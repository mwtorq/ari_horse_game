import SceneKit
import UIKit

/// Soft HT SoftCrownRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGEBlooms(on: root)
        addJGEStems(on: root)
        addJGELeaves(on: root)
        addJGEBees(on: root)
        addJGEDew(on: root)
        addJGEGrass(on: root)
        addJGEButterfly(on: root)
        addJGEStone(on: root)
        addJGESoil(on: root)
        addJGECloth(on: root)
        addJGEBase(on: root)
        addJGEShadow(on: root)
        polishSoftCrownRedBarnMossCrestMaterials(on: root)
    }

    private static func addJGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGEStems(on root: SCNNode) {
        if root.childNode(withName: "htJGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGEBees(on root: SCNNode) {
        if root.childNode(withName: "htJGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGEDew(on root: SCNNode) {
        if root.childNode(withName: "htJGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGEStone(on root: SCNNode) {
        if root.childNode(withName: "htJGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGESoil(on root: SCNNode) {
        if root.childNode(withName: "htJGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGECloth(on root: SCNNode) {
        if root.childNode(withName: "htJGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGEBase(on root: SCNNode) {
        if root.childNode(withName: "htJGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
