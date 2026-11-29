import SceneKit
import UIKit

/// Soft HT SoftCropBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAHBlooms(on: root)
        addIAHStems(on: root)
        addIAHLeaves(on: root)
        addIAHBees(on: root)
        addIAHDew(on: root)
        addIAHGrass(on: root)
        addIAHButterfly(on: root)
        addIAHStone(on: root)
        addIAHSoil(on: root)
        addIAHCloth(on: root)
        addIAHBase(on: root)
        addIAHShadow(on: root)
        polishSoftCropBagBarnMossCrestMaterials(on: root)
    }

    private static func addIAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAHStems(on root: SCNNode) {
        if root.childNode(withName: "htIAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAHBees(on root: SCNNode) {
        if root.childNode(withName: "htIAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAHDew(on root: SCNNode) {
        if root.childNode(withName: "htIAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAHStone(on root: SCNNode) {
        if root.childNode(withName: "htIAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAHBase(on root: SCNNode) {
        if root.childNode(withName: "htIAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
