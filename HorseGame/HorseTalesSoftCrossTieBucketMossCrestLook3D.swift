import SceneKit
import UIKit

/// Soft HT SoftCrossTieBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDKBlooms(on: root)
        addHDKStems(on: root)
        addHDKLeaves(on: root)
        addHDKBees(on: root)
        addHDKDew(on: root)
        addHDKGrass(on: root)
        addHDKButterfly(on: root)
        addHDKStone(on: root)
        addHDKSoil(on: root)
        addHDKCloth(on: root)
        addHDKBase(on: root)
        addHDKShadow(on: root)
        polishSoftCrossTieBucketMossCrestMaterials(on: root)
    }

    private static func addHDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDKStems(on root: SCNNode) {
        if root.childNode(withName: "htHDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDKBees(on root: SCNNode) {
        if root.childNode(withName: "htHDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDKDew(on root: SCNNode) {
        if root.childNode(withName: "htHDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDKStone(on root: SCNNode) {
        if root.childNode(withName: "htHDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDKBase(on root: SCNNode) {
        if root.childNode(withName: "htHDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
