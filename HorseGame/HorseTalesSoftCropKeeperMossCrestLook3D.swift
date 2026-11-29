import SceneKit
import UIKit

/// Soft HT SoftCropKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIADBlooms(on: root)
        addIADStems(on: root)
        addIADLeaves(on: root)
        addIADBees(on: root)
        addIADDew(on: root)
        addIADGrass(on: root)
        addIADButterfly(on: root)
        addIADStone(on: root)
        addIADSoil(on: root)
        addIADCloth(on: root)
        addIADBase(on: root)
        addIADShadow(on: root)
        polishSoftCropKeeperMossCrestMaterials(on: root)
    }

    private static func addIADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIADStems(on root: SCNNode) {
        if root.childNode(withName: "htIADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIADBees(on root: SCNNode) {
        if root.childNode(withName: "htIADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIADDew(on root: SCNNode) {
        if root.childNode(withName: "htIADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIADGrass(on root: SCNNode) {
        if root.childNode(withName: "htIADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIADStone(on root: SCNNode) {
        if root.childNode(withName: "htIADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIADSoil(on root: SCNNode) {
        if root.childNode(withName: "htIADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIADCloth(on root: SCNNode) {
        if root.childNode(withName: "htIADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIADBase(on root: SCNNode) {
        if root.childNode(withName: "htIADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIADShadow(on root: SCNNode) {
        if root.childNode(withName: "htIADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIADShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
