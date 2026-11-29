import SceneKit
import UIKit

/// Soft HT SoftYokeRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYokeRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMNBlooms(on: root)
        addGMNStems(on: root)
        addGMNLeaves(on: root)
        addGMNBees(on: root)
        addGMNDew(on: root)
        addGMNGrass(on: root)
        addGMNButterfly(on: root)
        addGMNStone(on: root)
        addGMNSoil(on: root)
        addGMNCloth(on: root)
        addGMNBase(on: root)
        addGMNShadow(on: root)
        polishSoftYokeRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softYokeRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMNStems(on root: SCNNode) {
        if root.childNode(withName: "htGMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softYokeRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softYokeRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMNBees(on root: SCNNode) {
        if root.childNode(withName: "htGMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softYokeRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMNDew(on root: SCNNode) {
        if root.childNode(withName: "htGMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softYokeRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softYokeRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softYokeRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMNStone(on root: SCNNode) {
        if root.childNode(withName: "htGMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softYokeRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYokeRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYokeRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMNBase(on root: SCNNode) {
        if root.childNode(withName: "htGMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYokeRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYokeRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYokeRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
