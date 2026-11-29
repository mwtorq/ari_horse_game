import SceneKit
import UIKit

/// Soft HT SoftScopeCartBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScopeCartBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHEBlooms(on: root)
        addGHEStems(on: root)
        addGHELeaves(on: root)
        addGHEBees(on: root)
        addGHEDew(on: root)
        addGHEGrass(on: root)
        addGHEButterfly(on: root)
        addGHEStone(on: root)
        addGHESoil(on: root)
        addGHECloth(on: root)
        addGHEBase(on: root)
        addGHEShadow(on: root)
        polishSoftScopeCartBarnMossCrestMaterials(on: root)
    }

    private static func addGHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScopeCartBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHEStems(on root: SCNNode) {
        if root.childNode(withName: "htGHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScopeCartBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScopeCartBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHEBees(on root: SCNNode) {
        if root.childNode(withName: "htGHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScopeCartBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHEDew(on root: SCNNode) {
        if root.childNode(withName: "htGHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScopeCartBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScopeCartBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScopeCartBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHEStone(on root: SCNNode) {
        if root.childNode(withName: "htGHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScopeCartBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHESoil(on root: SCNNode) {
        if root.childNode(withName: "htGHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScopeCartBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHECloth(on root: SCNNode) {
        if root.childNode(withName: "htGHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScopeCartBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHEBase(on root: SCNNode) {
        if root.childNode(withName: "htGHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScopeCartBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScopeCartBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScopeCartBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
