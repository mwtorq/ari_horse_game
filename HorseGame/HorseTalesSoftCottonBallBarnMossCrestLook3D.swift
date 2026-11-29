import SceneKit
import UIKit

/// Soft HT SoftCottonBallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonBallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDKBlooms(on: root)
        addGDKStems(on: root)
        addGDKLeaves(on: root)
        addGDKBees(on: root)
        addGDKDew(on: root)
        addGDKGrass(on: root)
        addGDKButterfly(on: root)
        addGDKStone(on: root)
        addGDKSoil(on: root)
        addGDKCloth(on: root)
        addGDKBase(on: root)
        addGDKShadow(on: root)
        polishSoftCottonBallBarnMossCrestMaterials(on: root)
    }

    private static func addGDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonBallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDKStems(on root: SCNNode) {
        if root.childNode(withName: "htGDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonBallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonBallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDKBees(on root: SCNNode) {
        if root.childNode(withName: "htGDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonBallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDKDew(on root: SCNNode) {
        if root.childNode(withName: "htGDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonBallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonBallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonBallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDKStone(on root: SCNNode) {
        if root.childNode(withName: "htGDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonBallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonBallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonBallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDKBase(on root: SCNNode) {
        if root.childNode(withName: "htGDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonBallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonBallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonBallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
