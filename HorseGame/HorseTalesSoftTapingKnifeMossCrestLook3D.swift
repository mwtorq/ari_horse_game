import SceneKit
import UIKit

/// Soft HT SoftTapingKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapingKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGEBlooms(on: root)
        addDGEStems(on: root)
        addDGELeaves(on: root)
        addDGEBees(on: root)
        addDGEDew(on: root)
        addDGEGrass(on: root)
        addDGEButterfly(on: root)
        addDGEStone(on: root)
        addDGESoil(on: root)
        addDGECloth(on: root)
        addDGEBase(on: root)
        addDGEShadow(on: root)
        polishSoftTapingKnifeMossCrestMaterials(on: root)
    }

    private static func addDGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapingKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGEStems(on root: SCNNode) {
        if root.childNode(withName: "htDGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapingKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapingKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGEBees(on root: SCNNode) {
        if root.childNode(withName: "htDGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapingKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGEDew(on root: SCNNode) {
        if root.childNode(withName: "htDGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapingKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapingKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapingKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGEStone(on root: SCNNode) {
        if root.childNode(withName: "htDGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapingKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGESoil(on root: SCNNode) {
        if root.childNode(withName: "htDGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapingKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGECloth(on root: SCNNode) {
        if root.childNode(withName: "htDGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapingKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGEBase(on root: SCNNode) {
        if root.childNode(withName: "htDGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapingKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapingKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapingKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
