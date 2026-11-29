import SceneKit
import UIKit

/// Soft HT SoftCropDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBCBlooms(on: root)
        addIBCStems(on: root)
        addIBCLeaves(on: root)
        addIBCBees(on: root)
        addIBCDew(on: root)
        addIBCGrass(on: root)
        addIBCButterfly(on: root)
        addIBCStone(on: root)
        addIBCSoil(on: root)
        addIBCCloth(on: root)
        addIBCBase(on: root)
        addIBCShadow(on: root)
        polishSoftCropDryBarnMossCrestMaterials(on: root)
    }

    private static func addIBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBCStems(on root: SCNNode) {
        if root.childNode(withName: "htIBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBCBees(on root: SCNNode) {
        if root.childNode(withName: "htIBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBCDew(on root: SCNNode) {
        if root.childNode(withName: "htIBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBCStone(on root: SCNNode) {
        if root.childNode(withName: "htIBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBCBase(on root: SCNNode) {
        if root.childNode(withName: "htIBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
