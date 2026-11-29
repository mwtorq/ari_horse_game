import SceneKit
import UIKit

/// Soft HT SoftCropHuntBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropHuntBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAEBlooms(on: root)
        addIAEStems(on: root)
        addIAELeaves(on: root)
        addIAEBees(on: root)
        addIAEDew(on: root)
        addIAEGrass(on: root)
        addIAEButterfly(on: root)
        addIAEStone(on: root)
        addIAESoil(on: root)
        addIAECloth(on: root)
        addIAEBase(on: root)
        addIAEShadow(on: root)
        polishSoftCropHuntBarnMossCrestMaterials(on: root)
    }

    private static func addIAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropHuntBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAEStems(on root: SCNNode) {
        if root.childNode(withName: "htIAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropHuntBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropHuntBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAEBees(on root: SCNNode) {
        if root.childNode(withName: "htIAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropHuntBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAEDew(on root: SCNNode) {
        if root.childNode(withName: "htIAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropHuntBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropHuntBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropHuntBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAEStone(on root: SCNNode) {
        if root.childNode(withName: "htIAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropHuntBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAESoil(on root: SCNNode) {
        if root.childNode(withName: "htIAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropHuntBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAECloth(on root: SCNNode) {
        if root.childNode(withName: "htIAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropHuntBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAEBase(on root: SCNNode) {
        if root.childNode(withName: "htIAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropHuntBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropHuntBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropHuntBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
