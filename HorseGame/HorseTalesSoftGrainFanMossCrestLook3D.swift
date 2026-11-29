import SceneKit
import UIKit

/// Soft HT SoftGrainFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUKBlooms(on: root)
        addGUKStems(on: root)
        addGUKLeaves(on: root)
        addGUKBees(on: root)
        addGUKDew(on: root)
        addGUKGrass(on: root)
        addGUKButterfly(on: root)
        addGUKStone(on: root)
        addGUKSoil(on: root)
        addGUKCloth(on: root)
        addGUKBase(on: root)
        addGUKShadow(on: root)
        polishSoftGrainFanMossCrestMaterials(on: root)
    }

    private static func addGUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUKStems(on root: SCNNode) {
        if root.childNode(withName: "htGUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUKBees(on root: SCNNode) {
        if root.childNode(withName: "htGUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUKDew(on root: SCNNode) {
        if root.childNode(withName: "htGUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUKStone(on root: SCNNode) {
        if root.childNode(withName: "htGUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUKBase(on root: SCNNode) {
        if root.childNode(withName: "htGUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
