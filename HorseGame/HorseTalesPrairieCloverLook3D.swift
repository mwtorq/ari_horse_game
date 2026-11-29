import SceneKit
import UIKit

/// Soft HT PrairieClover accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPrairieCloverLook3D {

    static func applyAll(on root: SCNNode) {
        addPclBlooms(on: root)
        addPclStems(on: root)
        addPclLeaves(on: root)
        addPclBees(on: root)
        addPclDew(on: root)
        addPclGrass(on: root)
        addPclButterfly(on: root)
        addPclStone(on: root)
        addPclSoil(on: root)
        addPclCloth(on: root)
        addPclBase(on: root)
        addPclShadow(on: root)
        polishPrairieCloverMaterials(on: root)
    }

    private static func addPclBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPclBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.prairieCloverBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.18, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPclStems(on root: SCNNode) {
        if root.childNode(withName: "htPclStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.prairieCloverStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.09, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPclLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPclLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.prairieCloverLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.21, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPclBees(on root: SCNNode) {
        if root.childNode(withName: "htPclBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.prairieCloverBee(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.28, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPclDew(on root: SCNNode) {
        if root.childNode(withName: "htPclDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.prairieCloverDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.1, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPclGrass(on root: SCNNode) {
        if root.childNode(withName: "htPclGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.prairieCloverGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.2, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPclButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPclButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.prairieCloverButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.34, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPclStone(on root: SCNNode) {
        if root.childNode(withName: "htPclStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.prairieCloverStone(index: i)
            st.position = SCNVector3(p.x + -0.7 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPclSoil(on root: SCNNode) {
        if root.childNode(withName: "htPclSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.prairieCloverSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPclCloth(on root: SCNNode) {
        if root.childNode(withName: "htPclCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.prairieCloverCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPclBase(on root: SCNNode) {
        if root.childNode(withName: "htPclBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.prairieCloverBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPclShadow(on root: SCNNode) {
        if root.childNode(withName: "htPclShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPclShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.prairieCloverShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPrairieCloverMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
