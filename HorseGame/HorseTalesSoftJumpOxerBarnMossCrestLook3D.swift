import SceneKit
import UIKit

/// Soft HT SoftJumpOxerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpOxerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEEBlooms(on: root)
        addHEEStems(on: root)
        addHEELeaves(on: root)
        addHEEBees(on: root)
        addHEEDew(on: root)
        addHEEGrass(on: root)
        addHEEButterfly(on: root)
        addHEEStone(on: root)
        addHEESoil(on: root)
        addHEECloth(on: root)
        addHEEBase(on: root)
        addHEEShadow(on: root)
        polishSoftJumpOxerBarnMossCrestMaterials(on: root)
    }

    private static func addHEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpOxerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEEStems(on root: SCNNode) {
        if root.childNode(withName: "htHEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpOxerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpOxerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEEBees(on root: SCNNode) {
        if root.childNode(withName: "htHEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpOxerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEEDew(on root: SCNNode) {
        if root.childNode(withName: "htHEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpOxerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpOxerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpOxerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEEStone(on root: SCNNode) {
        if root.childNode(withName: "htHEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpOxerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEESoil(on root: SCNNode) {
        if root.childNode(withName: "htHEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpOxerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEECloth(on root: SCNNode) {
        if root.childNode(withName: "htHEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpOxerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEEBase(on root: SCNNode) {
        if root.childNode(withName: "htHEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpOxerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpOxerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpOxerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
