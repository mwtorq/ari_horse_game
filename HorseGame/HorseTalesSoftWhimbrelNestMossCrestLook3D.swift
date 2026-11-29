import SceneKit
import UIKit

/// Soft HT SoftWhimbrelNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhimbrelNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMEBlooms(on: root)
        addBMEStems(on: root)
        addBMELeaves(on: root)
        addBMEBees(on: root)
        addBMEDew(on: root)
        addBMEGrass(on: root)
        addBMEButterfly(on: root)
        addBMEStone(on: root)
        addBMESoil(on: root)
        addBMECloth(on: root)
        addBMEBase(on: root)
        addBMEShadow(on: root)
        polishSoftWhimbrelNestMossCrestMaterials(on: root)
    }

    private static func addBMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhimbrelNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMEStems(on root: SCNNode) {
        if root.childNode(withName: "htBMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhimbrelNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMELeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhimbrelNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMEBees(on root: SCNNode) {
        if root.childNode(withName: "htBMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhimbrelNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMEDew(on root: SCNNode) {
        if root.childNode(withName: "htBMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhimbrelNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhimbrelNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhimbrelNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMEStone(on root: SCNNode) {
        if root.childNode(withName: "htBMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhimbrelNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMESoil(on root: SCNNode) {
        if root.childNode(withName: "htBMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMESoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhimbrelNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMECloth(on root: SCNNode) {
        if root.childNode(withName: "htBMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMECloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhimbrelNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMEBase(on root: SCNNode) {
        if root.childNode(withName: "htBMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhimbrelNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMEShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhimbrelNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhimbrelNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
