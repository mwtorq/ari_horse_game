import SceneKit
import UIKit

/// Soft HT SoftStableFeedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableFeedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRKBlooms(on: root)
        addGRKStems(on: root)
        addGRKLeaves(on: root)
        addGRKBees(on: root)
        addGRKDew(on: root)
        addGRKGrass(on: root)
        addGRKButterfly(on: root)
        addGRKStone(on: root)
        addGRKSoil(on: root)
        addGRKCloth(on: root)
        addGRKBase(on: root)
        addGRKShadow(on: root)
        polishSoftStableFeedMossCrestMaterials(on: root)
    }

    private static func addGRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableFeedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRKStems(on root: SCNNode) {
        if root.childNode(withName: "htGRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableFeedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableFeedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRKBees(on root: SCNNode) {
        if root.childNode(withName: "htGRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableFeedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRKDew(on root: SCNNode) {
        if root.childNode(withName: "htGRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableFeedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableFeedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableFeedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRKStone(on root: SCNNode) {
        if root.childNode(withName: "htGRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableFeedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFeedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFeedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRKBase(on root: SCNNode) {
        if root.childNode(withName: "htGRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFeedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFeedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableFeedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
