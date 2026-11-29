import SceneKit
import UIKit

/// Soft HT SoftTrailBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAKBlooms(on: root)
        addFAKStems(on: root)
        addFAKLeaves(on: root)
        addFAKBees(on: root)
        addFAKDew(on: root)
        addFAKGrass(on: root)
        addFAKButterfly(on: root)
        addFAKStone(on: root)
        addFAKSoil(on: root)
        addFAKCloth(on: root)
        addFAKBase(on: root)
        addFAKShadow(on: root)
        polishSoftTrailBootForgeMossCrestMaterials(on: root)
    }

    private static func addFAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAKStems(on root: SCNNode) {
        if root.childNode(withName: "htFAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAKBees(on root: SCNNode) {
        if root.childNode(withName: "htFAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAKDew(on root: SCNNode) {
        if root.childNode(withName: "htFAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAKStone(on root: SCNNode) {
        if root.childNode(withName: "htFAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAKBase(on root: SCNNode) {
        if root.childNode(withName: "htFAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
