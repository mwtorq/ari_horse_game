import SceneKit
import UIKit

/// Soft HT SoftCrupperRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMOBlooms(on: root)
        addGMOStems(on: root)
        addGMOLeaves(on: root)
        addGMOBees(on: root)
        addGMODew(on: root)
        addGMOGrass(on: root)
        addGMOButterfly(on: root)
        addGMOStone(on: root)
        addGMOSoil(on: root)
        addGMOCloth(on: root)
        addGMOBase(on: root)
        addGMOShadow(on: root)
        polishSoftCrupperRaceMossCrestMaterials(on: root)
    }

    private static func addGMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMOStems(on root: SCNNode) {
        if root.childNode(withName: "htGMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMOBees(on root: SCNNode) {
        if root.childNode(withName: "htGMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMODew(on root: SCNNode) {
        if root.childNode(withName: "htGMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMOStone(on root: SCNNode) {
        if root.childNode(withName: "htGMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrupperRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrupperRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMOBase(on root: SCNNode) {
        if root.childNode(withName: "htGMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrupperRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrupperRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
