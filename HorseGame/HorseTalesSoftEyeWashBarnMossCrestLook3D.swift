import SceneKit
import UIKit

/// Soft HT SoftEyeWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFKBlooms(on: root)
        addKFKStems(on: root)
        addKFKLeaves(on: root)
        addKFKBees(on: root)
        addKFKDew(on: root)
        addKFKGrass(on: root)
        addKFKButterfly(on: root)
        addKFKStone(on: root)
        addKFKSoil(on: root)
        addKFKCloth(on: root)
        addKFKBase(on: root)
        addKFKShadow(on: root)
        polishSoftEyeWashBarnMossCrestMaterials(on: root)
    }

    private static func addKFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFKStems(on root: SCNNode) {
        if root.childNode(withName: "htKFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFKBees(on root: SCNNode) {
        if root.childNode(withName: "htKFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFKDew(on root: SCNNode) {
        if root.childNode(withName: "htKFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFKStone(on root: SCNNode) {
        if root.childNode(withName: "htKFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFKBase(on root: SCNNode) {
        if root.childNode(withName: "htKFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
