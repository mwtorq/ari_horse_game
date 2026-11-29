import SceneKit
import UIKit

/// Soft HT SoftCropSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAKBlooms(on: root)
        addIAKStems(on: root)
        addIAKLeaves(on: root)
        addIAKBees(on: root)
        addIAKDew(on: root)
        addIAKGrass(on: root)
        addIAKButterfly(on: root)
        addIAKStone(on: root)
        addIAKSoil(on: root)
        addIAKCloth(on: root)
        addIAKBase(on: root)
        addIAKShadow(on: root)
        polishSoftCropSpongeMossCrestMaterials(on: root)
    }

    private static func addIAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAKStems(on root: SCNNode) {
        if root.childNode(withName: "htIAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAKBees(on root: SCNNode) {
        if root.childNode(withName: "htIAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAKDew(on root: SCNNode) {
        if root.childNode(withName: "htIAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAKStone(on root: SCNNode) {
        if root.childNode(withName: "htIAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAKBase(on root: SCNNode) {
        if root.childNode(withName: "htIAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
