import SceneKit
import UIKit

/// Soft HT SoftLungingRingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungingRingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIPBlooms(on: root)
        addGIPStems(on: root)
        addGIPLeaves(on: root)
        addGIPBees(on: root)
        addGIPDew(on: root)
        addGIPGrass(on: root)
        addGIPButterfly(on: root)
        addGIPStone(on: root)
        addGIPSoil(on: root)
        addGIPCloth(on: root)
        addGIPBase(on: root)
        addGIPShadow(on: root)
        polishSoftLungingRingBarnMossCrestMaterials(on: root)
    }

    private static func addGIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungingRingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIPStems(on root: SCNNode) {
        if root.childNode(withName: "htGIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungingRingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungingRingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIPBees(on root: SCNNode) {
        if root.childNode(withName: "htGIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungingRingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIPDew(on root: SCNNode) {
        if root.childNode(withName: "htGIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungingRingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungingRingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungingRingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIPStone(on root: SCNNode) {
        if root.childNode(withName: "htGIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungingRingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIPBase(on root: SCNNode) {
        if root.childNode(withName: "htGIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungingRingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
