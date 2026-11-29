import SceneKit
import UIKit

/// Soft HT SoftFlashNoseRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashNoseRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMCBlooms(on: root)
        addGMCStems(on: root)
        addGMCLeaves(on: root)
        addGMCBees(on: root)
        addGMCDew(on: root)
        addGMCGrass(on: root)
        addGMCButterfly(on: root)
        addGMCStone(on: root)
        addGMCSoil(on: root)
        addGMCCloth(on: root)
        addGMCBase(on: root)
        addGMCShadow(on: root)
        polishSoftFlashNoseRaceMossCrestMaterials(on: root)
    }

    private static func addGMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashNoseRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMCStems(on root: SCNNode) {
        if root.childNode(withName: "htGMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashNoseRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashNoseRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMCBees(on root: SCNNode) {
        if root.childNode(withName: "htGMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashNoseRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMCDew(on root: SCNNode) {
        if root.childNode(withName: "htGMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashNoseRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashNoseRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashNoseRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMCStone(on root: SCNNode) {
        if root.childNode(withName: "htGMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashNoseRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashNoseRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashNoseRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMCBase(on root: SCNNode) {
        if root.childNode(withName: "htGMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashNoseRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashNoseRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashNoseRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
