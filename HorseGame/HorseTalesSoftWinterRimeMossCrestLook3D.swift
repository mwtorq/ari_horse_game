import SceneKit
import UIKit

/// Soft HT SoftWinterRimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterRimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbsBlooms(on: root)
        addPbsStems(on: root)
        addPbsLeaves(on: root)
        addPbsBees(on: root)
        addPbsDew(on: root)
        addPbsGrass(on: root)
        addPbsButterfly(on: root)
        addPbsStone(on: root)
        addPbsSoil(on: root)
        addPbsCloth(on: root)
        addPbsBase(on: root)
        addPbsShadow(on: root)
        polishSoftWinterRimeMossCrestMaterials(on: root)
    }

    private static func addPbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterRimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbsStems(on root: SCNNode) {
        if root.childNode(withName: "htPbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterRimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterRimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbsBees(on root: SCNNode) {
        if root.childNode(withName: "htPbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterRimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbsDew(on root: SCNNode) {
        if root.childNode(withName: "htPbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterRimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterRimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterRimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbsStone(on root: SCNNode) {
        if root.childNode(withName: "htPbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterRimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbsBase(on root: SCNNode) {
        if root.childNode(withName: "htPbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbsShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterRimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
