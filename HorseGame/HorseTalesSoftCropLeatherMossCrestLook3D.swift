import SceneKit
import UIKit

/// Soft HT SoftCropLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAYBlooms(on: root)
        addIAYStems(on: root)
        addIAYLeaves(on: root)
        addIAYBees(on: root)
        addIAYDew(on: root)
        addIAYGrass(on: root)
        addIAYButterfly(on: root)
        addIAYStone(on: root)
        addIAYSoil(on: root)
        addIAYCloth(on: root)
        addIAYBase(on: root)
        addIAYShadow(on: root)
        polishSoftCropLeatherMossCrestMaterials(on: root)
    }

    private static func addIAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAYStems(on root: SCNNode) {
        if root.childNode(withName: "htIAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAYBees(on root: SCNNode) {
        if root.childNode(withName: "htIAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAYDew(on root: SCNNode) {
        if root.childNode(withName: "htIAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAYStone(on root: SCNNode) {
        if root.childNode(withName: "htIAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAYBase(on root: SCNNode) {
        if root.childNode(withName: "htIAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
