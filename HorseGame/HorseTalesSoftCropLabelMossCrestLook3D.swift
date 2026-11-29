import SceneKit
import UIKit

/// Soft HT SoftCropLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIANBlooms(on: root)
        addIANStems(on: root)
        addIANLeaves(on: root)
        addIANBees(on: root)
        addIANDew(on: root)
        addIANGrass(on: root)
        addIANButterfly(on: root)
        addIANStone(on: root)
        addIANSoil(on: root)
        addIANCloth(on: root)
        addIANBase(on: root)
        addIANShadow(on: root)
        polishSoftCropLabelMossCrestMaterials(on: root)
    }

    private static func addIANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIANStems(on root: SCNNode) {
        if root.childNode(withName: "htIANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIANBees(on root: SCNNode) {
        if root.childNode(withName: "htIANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIANDew(on root: SCNNode) {
        if root.childNode(withName: "htIANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIANGrass(on root: SCNNode) {
        if root.childNode(withName: "htIANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIANStone(on root: SCNNode) {
        if root.childNode(withName: "htIANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIANSoil(on root: SCNNode) {
        if root.childNode(withName: "htIANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIANCloth(on root: SCNNode) {
        if root.childNode(withName: "htIANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIANBase(on root: SCNNode) {
        if root.childNode(withName: "htIANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIANShadow(on root: SCNNode) {
        if root.childNode(withName: "htIANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIANShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
