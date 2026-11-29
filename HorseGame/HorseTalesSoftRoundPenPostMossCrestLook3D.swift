import SceneKit
import UIKit

/// Soft HT SoftRoundPenPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBKBlooms(on: root)
        addHBKStems(on: root)
        addHBKLeaves(on: root)
        addHBKBees(on: root)
        addHBKDew(on: root)
        addHBKGrass(on: root)
        addHBKButterfly(on: root)
        addHBKStone(on: root)
        addHBKSoil(on: root)
        addHBKCloth(on: root)
        addHBKBase(on: root)
        addHBKShadow(on: root)
        polishSoftRoundPenPostMossCrestMaterials(on: root)
    }

    private static func addHBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBKStems(on root: SCNNode) {
        if root.childNode(withName: "htHBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBKBees(on root: SCNNode) {
        if root.childNode(withName: "htHBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBKDew(on root: SCNNode) {
        if root.childNode(withName: "htHBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBKStone(on root: SCNNode) {
        if root.childNode(withName: "htHBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBKBase(on root: SCNNode) {
        if root.childNode(withName: "htHBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
