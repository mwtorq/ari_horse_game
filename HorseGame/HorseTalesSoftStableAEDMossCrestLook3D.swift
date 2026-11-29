import SceneKit
import UIKit

/// Soft HT SoftStableAEDMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableAEDMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSBBlooms(on: root)
        addGSBStems(on: root)
        addGSBLeaves(on: root)
        addGSBBees(on: root)
        addGSBDew(on: root)
        addGSBGrass(on: root)
        addGSBButterfly(on: root)
        addGSBStone(on: root)
        addGSBSoil(on: root)
        addGSBCloth(on: root)
        addGSBBase(on: root)
        addGSBShadow(on: root)
        polishSoftStableAEDMossCrestMaterials(on: root)
    }

    private static func addGSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableAEDMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSBStems(on root: SCNNode) {
        if root.childNode(withName: "htGSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableAEDMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableAEDMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSBBees(on root: SCNNode) {
        if root.childNode(withName: "htGSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableAEDMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSBDew(on root: SCNNode) {
        if root.childNode(withName: "htGSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableAEDMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableAEDMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableAEDMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSBStone(on root: SCNNode) {
        if root.childNode(withName: "htGSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableAEDMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableAEDMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableAEDMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSBBase(on root: SCNNode) {
        if root.childNode(withName: "htGSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableAEDMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableAEDMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableAEDMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
