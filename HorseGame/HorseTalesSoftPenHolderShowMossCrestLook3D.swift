import SceneKit
import UIKit

/// Soft HT SoftPenHolderShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPenHolderShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBKBlooms(on: root)
        addGBKStems(on: root)
        addGBKLeaves(on: root)
        addGBKBees(on: root)
        addGBKDew(on: root)
        addGBKGrass(on: root)
        addGBKButterfly(on: root)
        addGBKStone(on: root)
        addGBKSoil(on: root)
        addGBKCloth(on: root)
        addGBKBase(on: root)
        addGBKShadow(on: root)
        polishSoftPenHolderShowMossCrestMaterials(on: root)
    }

    private static func addGBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPenHolderShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBKStems(on root: SCNNode) {
        if root.childNode(withName: "htGBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPenHolderShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPenHolderShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBKBees(on root: SCNNode) {
        if root.childNode(withName: "htGBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPenHolderShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBKDew(on root: SCNNode) {
        if root.childNode(withName: "htGBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPenHolderShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPenHolderShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPenHolderShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBKStone(on root: SCNNode) {
        if root.childNode(withName: "htGBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPenHolderShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPenHolderShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPenHolderShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBKBase(on root: SCNNode) {
        if root.childNode(withName: "htGBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPenHolderShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPenHolderShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPenHolderShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
