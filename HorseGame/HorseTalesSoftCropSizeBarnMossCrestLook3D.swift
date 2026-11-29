import SceneKit
import UIKit

/// Soft HT SoftCropSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAPBlooms(on: root)
        addIAPStems(on: root)
        addIAPLeaves(on: root)
        addIAPBees(on: root)
        addIAPDew(on: root)
        addIAPGrass(on: root)
        addIAPButterfly(on: root)
        addIAPStone(on: root)
        addIAPSoil(on: root)
        addIAPCloth(on: root)
        addIAPBase(on: root)
        addIAPShadow(on: root)
        polishSoftCropSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAPStems(on root: SCNNode) {
        if root.childNode(withName: "htIAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAPBees(on root: SCNNode) {
        if root.childNode(withName: "htIAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAPDew(on root: SCNNode) {
        if root.childNode(withName: "htIAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAPStone(on root: SCNNode) {
        if root.childNode(withName: "htIAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAPBase(on root: SCNNode) {
        if root.childNode(withName: "htIAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
