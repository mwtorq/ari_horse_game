import SceneKit
import UIKit

/// Soft HT SoftCropRubberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropRubberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAXBlooms(on: root)
        addIAXStems(on: root)
        addIAXLeaves(on: root)
        addIAXBees(on: root)
        addIAXDew(on: root)
        addIAXGrass(on: root)
        addIAXButterfly(on: root)
        addIAXStone(on: root)
        addIAXSoil(on: root)
        addIAXCloth(on: root)
        addIAXBase(on: root)
        addIAXShadow(on: root)
        polishSoftCropRubberMossCrestMaterials(on: root)
    }

    private static func addIAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropRubberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAXStems(on root: SCNNode) {
        if root.childNode(withName: "htIAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropRubberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropRubberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAXBees(on root: SCNNode) {
        if root.childNode(withName: "htIAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropRubberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAXDew(on root: SCNNode) {
        if root.childNode(withName: "htIAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropRubberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropRubberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropRubberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAXStone(on root: SCNNode) {
        if root.childNode(withName: "htIAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropRubberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropRubberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropRubberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAXBase(on root: SCNNode) {
        if root.childNode(withName: "htIAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropRubberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCropRubberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropRubberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
