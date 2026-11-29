import SceneKit
import UIKit

/// Soft HT SoftPodiumWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZKBlooms(on: root)
        addIZKStems(on: root)
        addIZKLeaves(on: root)
        addIZKBees(on: root)
        addIZKDew(on: root)
        addIZKGrass(on: root)
        addIZKButterfly(on: root)
        addIZKStone(on: root)
        addIZKSoil(on: root)
        addIZKCloth(on: root)
        addIZKBase(on: root)
        addIZKShadow(on: root)
        polishSoftPodiumWashBarnMossCrestMaterials(on: root)
    }

    private static func addIZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZKStems(on root: SCNNode) {
        if root.childNode(withName: "htIZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZKBees(on root: SCNNode) {
        if root.childNode(withName: "htIZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZKDew(on root: SCNNode) {
        if root.childNode(withName: "htIZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZKStone(on root: SCNNode) {
        if root.childNode(withName: "htIZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZKBase(on root: SCNNode) {
        if root.childNode(withName: "htIZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
