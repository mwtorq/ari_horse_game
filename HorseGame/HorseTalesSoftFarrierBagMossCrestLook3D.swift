import SceneKit
import UIKit

/// Soft HT SoftFarrierBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNEBlooms(on: root)
        addHNEStems(on: root)
        addHNELeaves(on: root)
        addHNEBees(on: root)
        addHNEDew(on: root)
        addHNEGrass(on: root)
        addHNEButterfly(on: root)
        addHNEStone(on: root)
        addHNESoil(on: root)
        addHNECloth(on: root)
        addHNEBase(on: root)
        addHNEShadow(on: root)
        polishSoftFarrierBagMossCrestMaterials(on: root)
    }

    private static func addHNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNEStems(on root: SCNNode) {
        if root.childNode(withName: "htHNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNEBees(on root: SCNNode) {
        if root.childNode(withName: "htHNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNEDew(on root: SCNNode) {
        if root.childNode(withName: "htHNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNEStone(on root: SCNNode) {
        if root.childNode(withName: "htHNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNESoil(on root: SCNNode) {
        if root.childNode(withName: "htHNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNECloth(on root: SCNNode) {
        if root.childNode(withName: "htHNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNEBase(on root: SCNNode) {
        if root.childNode(withName: "htHNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
