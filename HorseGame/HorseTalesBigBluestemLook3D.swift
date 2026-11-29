import SceneKit
import UIKit

/// Soft HT BigBluestem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBigBluestemLook3D {

    static func applyAll(on root: SCNNode) {
        addBbsBlooms(on: root)
        addBbsStems(on: root)
        addBbsLeaves(on: root)
        addBbsBees(on: root)
        addBbsDew(on: root)
        addBbsGrass(on: root)
        addBbsButterfly(on: root)
        addBbsStone(on: root)
        addBbsSoil(on: root)
        addBbsCloth(on: root)
        addBbsBase(on: root)
        addBbsShadow(on: root)
        polishBigBluestemMaterials(on: root)
    }

    private static func addBbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.bigBluestemBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.34, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbsStems(on root: SCNNode) {
        if root.childNode(withName: "htBbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.bigBluestemStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.17, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.bigBluestemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.37, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbsBees(on root: SCNNode) {
        if root.childNode(withName: "htBbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.bigBluestemBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.44, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbsDew(on root: SCNNode) {
        if root.childNode(withName: "htBbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.bigBluestemDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.18, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.bigBluestemGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.36, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.bigBluestemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.5, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbsStone(on root: SCNNode) {
        if root.childNode(withName: "htBbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.bigBluestemStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.bigBluestemSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.bigBluestemCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBbsBase(on root: SCNNode) {
        if root.childNode(withName: "htBbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.bigBluestemBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbsShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.bigBluestemShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBigBluestemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
