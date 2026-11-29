import SceneKit
import UIKit

/// Soft HT SoftReinClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVBBlooms(on: root)
        addHVBStems(on: root)
        addHVBLeaves(on: root)
        addHVBBees(on: root)
        addHVBDew(on: root)
        addHVBGrass(on: root)
        addHVBButterfly(on: root)
        addHVBStone(on: root)
        addHVBSoil(on: root)
        addHVBCloth(on: root)
        addHVBBase(on: root)
        addHVBShadow(on: root)
        polishSoftReinClipMossCrestMaterials(on: root)
    }

    private static func addHVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVBStems(on root: SCNNode) {
        if root.childNode(withName: "htHVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVBBees(on root: SCNNode) {
        if root.childNode(withName: "htHVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVBDew(on root: SCNNode) {
        if root.childNode(withName: "htHVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVBStone(on root: SCNNode) {
        if root.childNode(withName: "htHVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVBBase(on root: SCNNode) {
        if root.childNode(withName: "htHVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
