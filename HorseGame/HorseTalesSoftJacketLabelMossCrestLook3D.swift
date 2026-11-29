import SceneKit
import UIKit

/// Soft HT SoftJacketLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJEBlooms(on: root)
        addIJEStems(on: root)
        addIJELeaves(on: root)
        addIJEBees(on: root)
        addIJEDew(on: root)
        addIJEGrass(on: root)
        addIJEButterfly(on: root)
        addIJEStone(on: root)
        addIJESoil(on: root)
        addIJECloth(on: root)
        addIJEBase(on: root)
        addIJEShadow(on: root)
        polishSoftJacketLabelMossCrestMaterials(on: root)
    }

    private static func addIJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJEStems(on root: SCNNode) {
        if root.childNode(withName: "htIJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJEBees(on root: SCNNode) {
        if root.childNode(withName: "htIJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJEDew(on root: SCNNode) {
        if root.childNode(withName: "htIJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJEStone(on root: SCNNode) {
        if root.childNode(withName: "htIJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJESoil(on root: SCNNode) {
        if root.childNode(withName: "htIJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJECloth(on root: SCNNode) {
        if root.childNode(withName: "htIJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJEBase(on root: SCNNode) {
        if root.childNode(withName: "htIJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
