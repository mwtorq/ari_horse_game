import SceneKit
import UIKit

/// Soft HT SoftCropWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBBBlooms(on: root)
        addIBBStems(on: root)
        addIBBLeaves(on: root)
        addIBBBees(on: root)
        addIBBDew(on: root)
        addIBBGrass(on: root)
        addIBBButterfly(on: root)
        addIBBStone(on: root)
        addIBBSoil(on: root)
        addIBBCloth(on: root)
        addIBBBase(on: root)
        addIBBShadow(on: root)
        polishSoftCropWashBarnMossCrestMaterials(on: root)
    }

    private static func addIBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBBStems(on root: SCNNode) {
        if root.childNode(withName: "htIBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBBBees(on root: SCNNode) {
        if root.childNode(withName: "htIBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBBDew(on root: SCNNode) {
        if root.childNode(withName: "htIBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBBStone(on root: SCNNode) {
        if root.childNode(withName: "htIBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBBBase(on root: SCNNode) {
        if root.childNode(withName: "htIBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
