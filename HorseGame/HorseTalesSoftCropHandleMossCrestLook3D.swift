import SceneKit
import UIKit

/// Soft HT SoftCropHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKycBlooms(on: root)
        addKycStems(on: root)
        addKycLeaves(on: root)
        addKycBees(on: root)
        addKycDew(on: root)
        addKycGrass(on: root)
        addKycButterfly(on: root)
        addKycStone(on: root)
        addKycSoil(on: root)
        addKycCloth(on: root)
        addKycBase(on: root)
        addKycShadow(on: root)
        polishSoftCropHandleMossCrestMaterials(on: root)
    }

    private static func addKycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKycStems(on root: SCNNode) {
        if root.childNode(withName: "htKycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKycBees(on root: SCNNode) {
        if root.childNode(withName: "htKycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKycDew(on root: SCNNode) {
        if root.childNode(withName: "htKycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKycGrass(on root: SCNNode) {
        if root.childNode(withName: "htKycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKycStone(on root: SCNNode) {
        if root.childNode(withName: "htKycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKycSoil(on root: SCNNode) {
        if root.childNode(withName: "htKycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKycCloth(on root: SCNNode) {
        if root.childNode(withName: "htKycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKycBase(on root: SCNNode) {
        if root.childNode(withName: "htKycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKycShadow(on root: SCNNode) {
        if root.childNode(withName: "htKycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKycShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
