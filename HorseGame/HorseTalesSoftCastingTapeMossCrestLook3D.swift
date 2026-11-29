import SceneKit
import UIKit

/// Soft HT SoftCastingTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCastingTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJKBlooms(on: root)
        addCJKStems(on: root)
        addCJKLeaves(on: root)
        addCJKBees(on: root)
        addCJKDew(on: root)
        addCJKGrass(on: root)
        addCJKButterfly(on: root)
        addCJKStone(on: root)
        addCJKSoil(on: root)
        addCJKCloth(on: root)
        addCJKBase(on: root)
        addCJKShadow(on: root)
        polishSoftCastingTapeMossCrestMaterials(on: root)
    }

    private static func addCJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCastingTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJKStems(on root: SCNNode) {
        if root.childNode(withName: "htCJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCastingTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCastingTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJKBees(on root: SCNNode) {
        if root.childNode(withName: "htCJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCastingTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJKDew(on root: SCNNode) {
        if root.childNode(withName: "htCJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCastingTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCastingTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCastingTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJKStone(on root: SCNNode) {
        if root.childNode(withName: "htCJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCastingTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCastingTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCastingTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJKBase(on root: SCNNode) {
        if root.childNode(withName: "htCJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCastingTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCastingTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCastingTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
