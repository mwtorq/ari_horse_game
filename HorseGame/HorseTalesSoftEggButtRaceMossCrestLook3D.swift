import SceneKit
import UIKit

/// Soft HT SoftEggButtRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggButtRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLKBlooms(on: root)
        addGLKStems(on: root)
        addGLKLeaves(on: root)
        addGLKBees(on: root)
        addGLKDew(on: root)
        addGLKGrass(on: root)
        addGLKButterfly(on: root)
        addGLKStone(on: root)
        addGLKSoil(on: root)
        addGLKCloth(on: root)
        addGLKBase(on: root)
        addGLKShadow(on: root)
        polishSoftEggButtRaceMossCrestMaterials(on: root)
    }

    private static func addGLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggButtRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLKStems(on root: SCNNode) {
        if root.childNode(withName: "htGLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggButtRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggButtRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLKBees(on root: SCNNode) {
        if root.childNode(withName: "htGLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggButtRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLKDew(on root: SCNNode) {
        if root.childNode(withName: "htGLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggButtRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggButtRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggButtRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLKStone(on root: SCNNode) {
        if root.childNode(withName: "htGLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggButtRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggButtRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggButtRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLKBase(on root: SCNNode) {
        if root.childNode(withName: "htGLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggButtRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggButtRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggButtRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
