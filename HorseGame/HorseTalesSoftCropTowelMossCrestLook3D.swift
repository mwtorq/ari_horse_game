import SceneKit
import UIKit

/// Soft HT SoftCropTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIALBlooms(on: root)
        addIALStems(on: root)
        addIALLeaves(on: root)
        addIALBees(on: root)
        addIALDew(on: root)
        addIALGrass(on: root)
        addIALButterfly(on: root)
        addIALStone(on: root)
        addIALSoil(on: root)
        addIALCloth(on: root)
        addIALBase(on: root)
        addIALShadow(on: root)
        polishSoftCropTowelMossCrestMaterials(on: root)
    }

    private static func addIALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIALStems(on root: SCNNode) {
        if root.childNode(withName: "htIALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIALBees(on root: SCNNode) {
        if root.childNode(withName: "htIALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIALDew(on root: SCNNode) {
        if root.childNode(withName: "htIALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIALGrass(on root: SCNNode) {
        if root.childNode(withName: "htIALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIALStone(on root: SCNNode) {
        if root.childNode(withName: "htIALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIALSoil(on root: SCNNode) {
        if root.childNode(withName: "htIALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIALCloth(on root: SCNNode) {
        if root.childNode(withName: "htIALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIALBase(on root: SCNNode) {
        if root.childNode(withName: "htIALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIALShadow(on root: SCNNode) {
        if root.childNode(withName: "htIALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIALShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
